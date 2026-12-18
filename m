Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD44C606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 14:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yYrzfyga;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmIlv8rb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B+Y05hJwgHZ3OpC5vMxNPW0YwpA4I1RHa4+bbwVjA8Y=; b=yYrzfygayhDI5Y
	StQjaLbGLPiOxSLfpCkxEqjpJuho7ARgNnt0YK9COzAbsWfBTsML+GBXAYuVqMJLha40NJ0dbh+Wt
	YMgHN9w6feycA8bF1H5wIORV4fFf0ZkEY4IfXHPRQobGCgSeOprzXqSwOkv/tP+5JRgr1IVD0dvm0
	RdKQpMHyV0P9rBrs7fhbiBXzygoGERKG4ROpnpoYqH/KF8DIEvOJeM75JD3ulIujfmhSpnS9iBLWm
	mrUPkLGf718mqrOB696L6VwmnM9HlMeh4SgJTViokDf943+KAl2OtAh28qfwdb71xKxJJ9d5MwEsS
	vq46ljPMkxmrhd/2MDjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYWW-00000002hWb-2aV6;
	Fri, 18 Dec 2026 14:01:28 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYWH-00000002hQA-3uWx
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 14:01:15 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38a2dca7d39so3109510eec.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:01:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602473; x=1798207273; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B+Y05hJwgHZ3OpC5vMxNPW0YwpA4I1RHa4+bbwVjA8Y=;
        b=vmIlv8rbzp+utHdVNTBBK2AsOFxD9/R5f9l50Yd+RlD4XJbZd4uOLs6X2MBOAiIX7U
         7GiwwF3PfaEa6WlxpAk4YwDow1AaLzczg/kajqEMKgNFCVwa62SB6BOisJcXCD2UvncP
         PgqySugeZGBkeKtAkpDfWT5D2I08ufdhktwZR3H35lp/OUYWXRxM7V/ij44vc2ngd5jt
         a9AVY2ladK3zazI4Pis96gnShipJWnLNo0pOqKIlAstcw+nYz5Lr5kAl9+uqwGA2X8EM
         QIY0x7aMDUmD8XjJh9q8nFG7SvhyWKMGjgdTFaCH8fvYQIhe1FWlrPI85LIv7AlLzSXE
         Ynow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602473; x=1798207273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B+Y05hJwgHZ3OpC5vMxNPW0YwpA4I1RHa4+bbwVjA8Y=;
        b=JvE+BchK67DJooBIi07WLbS5A3OD97S7coRcQDaKdGg6tRaKPPgk6XErQTNe370Dkh
         MurRPRx+WsE8Fp6quE7/PmtYOTHMyYTj8/4w7mEjFf+BjFnT986DX/KLPLTPqIUF484z
         2ZjKaA4r9bRXx0S008xufIwQZq+NNeMr9zEZvKGY4QmdRVPl5wcwast30vKtTfpCIAiW
         E1uODBvs8rBfeSZaSnuEOGc8NqNlbMra7uUsI5EPJfc2C7ZbSFRfzT4WAMZF1dHxWu/U
         X2x7UtEq0HugzSL6NoW7Frnne6Zb18R2KxVgwSM/sKyImk1V23CFPeSell4LhtOgvRfT
         DvIA==
X-Forwarded-Encrypted: i=1; AL+hErHLAwAYnezO57oyf11NXhFn8P8TaeVH1PY7bYwsfTtxMx3n6zEPYwsPShM2pRY6DCPuWaMJRizmlk/bBXfnPQuU@lists.infradead.org
X-Gm-Message-State: AB4q+uHe9Bd0hkyOW8IHhaKme9eSbMnCXItJZKy69KDkkudEpvfXrrdQ
	PUs28ufQ/TBbPyBSlGPNDxtdZaBZL6/Uj2ptEDjhg2u5CxBZE1oHhepg
X-Gm-Gg: AZFdTZf2iZXpsEBvsFYj9F22EVkMF9KbOFjc47FSIQcmu7IUuMYl+Bc7ZLdSvjiI1BV
	+kJceDXkDc30d/M64EJj6yvncnsO+9Imk4AAN7XrtTtT7qG7tF0c0RyoE/wYiPuM7fF6N1HJ5Fd
	WvgpDK7KrBZNS7cjcBTUxfSuVLu3mBqXXSF0icF6k2KtUmIW79WUZ1CAR/N6KI2MkeIihkuThCS
	3RgX8CyOLISYjpPtpSZCJlIKsYaC/nzUKjo/AxI2+leWbCmXC4atck0w1pMJ9hohVLLkMgDfv5c
	Le7urLBooFi5NPVspYC069cpJQg6PfzjU8aOfGyvxLZzIscgfBkS7g4XvSdk8zmr1RJf31KrfOZ
	LROURxM0vxeIPvqIJ8p+bLX9ts/GFwoYaI14cxG96mQpyouS83ydYJZqrVS2abea3pQ3q3ck0ok
	iBsqDg9c5wn9HR4hq1R+mzG6qu5mo9yccZOWl+KJsqC6SWs6aEm6cWoAoYcyAqxPnB5OEHRQyga
	pQImSRi6KhHCYAYEhVwX9+CpdZY1iHxBVml8RBuC3OeNFoL3egDgew1VJSRpKIxR7naNyK0b7rw
	5r87wI+9pgSqp6YXcMB6goXR37fIgVOnDX4S+qd0xfw5+iLU6GrPpUmBAv9HEH+pyiKP6jwiN1s
	4cgL8H1uQm0442UYfAdsZRfhPeMJMyAHptqw4+9u1fe3eNY5kR8FZKUip47hLgNQXMDo=
X-Received: by 2002:a05:693c:2d97:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38a7221518emr7104452eec.1.1797602473215;
        Fri, 18 Dec 2026 06:01:13 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a801:4013:6475:f87e:217f:a218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm32284403eec.1.2026.12.18.06.01.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:01:12 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	alexander.stein@ew.tq-group.com,
	maudspierings@gocontroll.com,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 3/4] arm64: dts: imx8q-mek: Complete CSI port definitions in OV5640 overlays
Date: Fri, 18 Dec 2026 11:00:53 -0300
Message-ID: <20261218140054.34765-3-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218140054.34765-1-festevam@gmail.com>
References: <20261218140054.34765-1-festevam@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_060113_978408_FACF405C 
X-CRM114-Status: GOOD (  10.15  )
X-Spam-Score: -0.9 (/)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The OV5640 overlays extend CSI port@0 and rely on the base tree for
its reg property and the parent cell counts. DTC checks the overlays
before applying them and reports unit_address_vs_reg with W=1:

Warning (unit_address_vs_reg): /fragment@3/overlay/ports/port@0: node
has a unit name, but no reg or ranges property

Supply the same port number and cell counts in the overlays so DTC
can validate them independently.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi0.dtso | 5 +++++
 arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi1.dtso | 5 +++++
 arch/arm64/boot/dts/freescale/imx8qxp-mek-ov5640-csi.dtso | 5 +++++
 3 files changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi0.dtso b/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi0.dtso
index ceb63c28b21a..98df31d519d0 100644
--- a/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi0.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi0.dtso
@@ -52,7 +52,12 @@ &mipi_csi_0 {
 	status = "okay";
 
 	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
 		port@0 {
+			reg = <0>;
+
 			mipi_csi0_in: endpoint {
 				data-lanes = <1 2>;
 				remote-endpoint = <&ov5640_mipi_0_ep>;
diff --git a/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi1.dtso b/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi1.dtso
index 9e6d33c0315e..6daca30c5ac4 100644
--- a/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi1.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi1.dtso
@@ -52,7 +52,12 @@ &mipi_csi_1 {
 	status = "okay";
 
 	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
 		port@0 {
+			reg = <0>;
+
 			mipi_csi1_in: endpoint {
 				data-lanes = <1 2>;
 				remote-endpoint = <&ov5640_mipi_1_ep>;
diff --git a/arch/arm64/boot/dts/freescale/imx8qxp-mek-ov5640-csi.dtso b/arch/arm64/boot/dts/freescale/imx8qxp-mek-ov5640-csi.dtso
index dd65ed8bb37c..f7ec65a32b66 100644
--- a/arch/arm64/boot/dts/freescale/imx8qxp-mek-ov5640-csi.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8qxp-mek-ov5640-csi.dtso
@@ -51,7 +51,12 @@ &mipi_csi_0 {
 	status = "okay";
 
 	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
 		port@0 {
+			reg = <0>;
+
 			mipi_csi0_in: endpoint {
 				data-lanes = <1 2>;
 				remote-endpoint = <&ov5640_mipi_ep>;
-- 
2.43.0


