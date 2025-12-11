import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/add_to_cart_item/add_to_cart_item_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'addtocart_model.dart';
export 'addtocart_model.dart';

class AddtocartWidget extends StatefulWidget {
  const AddtocartWidget({
    super.key,
    this.parameter1,
    this.parameter2,
    this.parameter3,
    this.parameter4,
  });

  final String? parameter1;
  final String? parameter2;
  final double? parameter3;
  final DocumentReference? parameter4;

  @override
  State<AddtocartWidget> createState() => _AddtocartWidgetState();
}

class _AddtocartWidgetState extends State<AddtocartWidget> {
  late AddtocartModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AddtocartModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<MenuItemRecord>>(
      stream: queryMenuItemRecord(
        singleRecord: true,
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return AddToCartItemWidget();
        }
        List<MenuItemRecord> buttonMenuItemRecordList = snapshot.data!;
        // Return an empty Container when the item does not exist.
        if (snapshot.data!.isEmpty) {
          return Container();
        }
        final buttonMenuItemRecord = buttonMenuItemRecordList.isNotEmpty
            ? buttonMenuItemRecordList.first
            : null;

        return FFButtonWidget(
          onPressed: () async {
            await CartRecord.collection.doc().set({
              ...createCartRecordData(
                userId: currentUserReference,
                quantity: 1,
                name: buttonMenuItemRecord?.name,
                image: buttonMenuItemRecord?.image,
                addedTime: getCurrentTimestamp,
                price: buttonMenuItemRecord?.price,
              ),
              ...mapToFirestore(
                {
                  'item': [buttonMenuItemRecord?.reference],
                },
              ),
            });

            context.pushNamed(CartWidget.routeName);
          },
          text: FFLocalizations.of(context).getText(
            'y58bc4p4' /* Add to Cart */,
          ),
          icon: Icon(
            FFIcons.kshoppingBag,
            size: 24.0,
          ),
          options: FFButtonOptions(
            height: 56.0,
            padding: EdgeInsetsDirectional.fromSTEB(24.0, 16.0, 24.0, 16.0),
            iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
            iconColor: FlutterFlowTheme.of(context).primaryBackground,
            color: FlutterFlowTheme.of(context).primary,
            textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                  font: GoogleFonts.plusJakartaSans(
                    fontWeight:
                        FlutterFlowTheme.of(context).titleSmall.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleSmall.fontStyle,
                  ),
                  color: Colors.white,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).titleSmall.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                ),
            elevation: 0.0,
            borderRadius: BorderRadius.circular(12.0),
          ),
        );
      },
    );
  }
}
