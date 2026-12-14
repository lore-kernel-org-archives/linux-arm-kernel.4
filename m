Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7D6606A6BC
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HtHFgkl/;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wc8fIWsf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQJUU7eC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oV1duJcmtT0d8O0OoBcDA/dSC1jdivEN4S4zaPwP4jw=; b=HtHFgkl/3EdJNo
	0gVfCTE69Cf08ya5lSul5HTw07bdM2CMOtMuQh8ZANWMNCCBBw7FaEDRo7iIRXm4K1J0qrtd/oRvr
	RZWhpRdgiZS+WwbzFoOU0qdXIDkNH65fwfL66sRaLY5QIeJuyGea8iz/QgBRFCAwltxvemrWXRPwY
	7Uuqicji8f84Dif1+1zHxkoEnOwTX+/a6Mi11a6BGUP8RqsFQ2GkVAaDoaey8jYI2DJpEw0TrPGkW
	HVYSLjADKYA+N2TwL8Obc80q7GF53LN+tI/OsYeQ3rOGrweXB4MFnLxWQ6KJvdnoK+0qFCRuLoVAV
	uVptRynd/ohHYVbko5GA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Qp-00000007uPc-0sjv;
	Mon, 14 Dec 2026 14:53:39 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Qm-00000007uNn-3xcg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:53:38 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk8nQ3114128
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:53:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oV1duJcmtT0d8O0OoBcDA/dSC1jdivEN4S4zaPwP4jw=; b=Wc8fIWsf19kWPn6V
	fls8FDVIpx7BDvYwiXWu+sevnoIDYI8OnfGjvtcCb5ZeEB6t2E5lfViW5nL1YcJL
	nSfGbdom3VGeWLKCVq9VhT6kZNh4VHCo9BwE5sTxxRBWCMU/APi+xqKHPlAS1ZFo
	pxHNqftam37F94f9S/UykgRrnBPBVV1w/FFhqbgLACGEX9wO3/rkd+tnu4d8b/9/
	aoWJww2gWF/YO9HCt0OnK1Y2DBjLowQ2nRndBBOD2n2b6qOc6m/sCPp1jBmTqe+e
	4GGbyRa4vs6Oqa1+s8gTfKBaiIxo1EWv1tmlrpd+VjDIhlviL0/6/faDOEOZFK2+
	oTmIlQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfge84-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:53:35 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0717e54b0so33192355ad.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260015; x=1797864815; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oV1duJcmtT0d8O0OoBcDA/dSC1jdivEN4S4zaPwP4jw=;
        b=ZQJUU7eCGGNkOZpPdiqI6AQStf1Z+tGtFjcnCIPQANP5DRQsSewoS0ofFb3CL24ERZ
         01iY2LNyLOlQEFl/Y1IOCqtIjL6X4Njnwti/7wglY3Z6c9xRgy4wvJio5issLDYYR1w7
         P4aMn2FCgp1CNYK83tLKmL9VrfIpJGcdRW7noYyEMTm3PqMSPCzuJwTGKicqfFVDoMv4
         PeC53H/B+RpafInF1oECCi5DzaPRd97vFkQFFhz5DGeuySSVBZlGcLwtDmsAn9l2Tm4n
         pmux6IRFHfGTMd3RzvLst6PJ+p6E/NXyVtU5DED2bFYltErlJomVX2ZZcvd8qrgroNmo
         gLpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260015; x=1797864815;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oV1duJcmtT0d8O0OoBcDA/dSC1jdivEN4S4zaPwP4jw=;
        b=HEhcD48vwzeeaVO2rv/JBKtvR0QO58QxoZTH8t6PbOzbzIVr64bD0r5ztWAazawnk+
         PkK3aBQw/zXaa4pb/QRwzGwu+qPLg3hjkV8BNF+EjtohzIEhd68ls7m6apf2FDZGK8qX
         IrsBoDvDKifuFmYhytfS4ka0RgnQiijWbIVd1caNv26qSZT7XA7SGbWdLPI3TBuH7X6d
         Rhev10iB3kc+7fTPvETjNCOgqiE9ekAhHb27J38SfBxp7WgAj+vMnDYJRBpqb2Znj2W7
         xvJfvy/e4w69AO+l1f6Q50lRhsPRDS8CyDnmdHonW6GtC+H5S0sFjoM+zLMK2OHSr/7B
         lczg==
X-Forwarded-Encrypted: i=1; AL+hErFbuRIJDv+zUBKyWRHuAj8hVt5z2x36eV1EQgt3VY8S2uuB8PNdwEiOeRbnVmxNwrr3BkpmRu+4yOEL1budr96h@lists.infradead.org
X-Gm-Message-State: AB4q+uHBbJ09vobVODg1itt8k3QV4/FPXpN5g0PiXawhttBriwf5XWKm
	GGT4EtKcfcdGXBtaHwclELTqURXXdEB/Pg6KBCHrqRMc/uL19GQE5+meX+BlHYsPYYcFScXxEa3
	GfEwyPlr03+qb92CTwf74vAlH2uKKTkKXF158zUhgREqbAx63aywz8M/loE9RcJJ0boAI2kydX9
	D/tw==
X-Gm-Gg: AZFdTZegQdv5E9kf2RpEZ1jWY7oWAundQ6CNk5s59SpKEQUR1uhoPQbGjpvlaNkC83i
	q4PSdvapqmsEJlGuyboUtEnzO0PzB4w9WU/UQTXTv8M3XOOuLd84CsZ4Ijw9oF7TUGJHr3NboVh
	XKrl47pYwpXFZSt7jALNWjrhxRUZplpyMy82pwBVCyo4UnIQPbfWVmxaeLqRsAlI5NK3lm8AobM
	+m+YpkSt823+cKcmkYXltOnI3VwVRAr3BNPicDr0U7hCnf/+ciWZqxP6Omavl1ODbm2THemJNI6
	nU5iil7zd7R/WwGurBBUARCwppPNTB1iEtZzlFoX88YZh1lSiaomv4sRlUP6pOWVoSD4c8M2XI7
	ePefdZSDMMCccmod2eyjnl0zTg8U6L3uVVJqCZzNObPuGd5jtZgQTbyKqa00TcVpAKzdBOSPS7e
	n6kJM=
X-Received: by 2002:a17:90b:1807:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b8e9fd33ddmr5124131a91.27.1797260014161;
        Mon, 14 Dec 2026 06:53:34 -0800 (PST)
X-Received: by 2002:a17:90b:1807:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b8e9fd33ddmr5124078a91.27.1797260013574;
        Mon, 14 Dec 2026 06:53:33 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:33 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:08 +0530
Subject: [PATCH net-next v5 01/10] dt-bindings: net: ti,dp83867: add supply
 properties
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-shikra_ethernet-v5-1-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
In-Reply-To: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=1971;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=z+PyDNf5P5GrphnrmifIky+gBG2yNFamfJi05DhYC8I=;
 b=WbGl4W5fBdmRaRbc7BaXRrxCqNudh4Dknu5Hw48TYfV9FG8XSXAr9eNTLI3oteTXrTNyv/Dbk
 kVT0nTibp2BAXdIMVNYFKcpPIR2erxL0DbsalpASHuCjewyH2y9ZlFJ
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: 3ygrkz7jumS5JfOsoyBh1xka4VQgjQwr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXztsILTW5q15L
 M+musG2BzEZ+NYy+exvIdqMG6vEw7AkPUOyrX0TlNt7q13yXItfcMo8lZGkqAGczUy41MPzG4h9
 OGvHTkedjI+6rdjfVmh1qOaFTjKu8ThE5LVKglF0Ceyto8WgUGJiXPFC6J1JnaEyBu3IxkBUJkJ
 LXjnfaj0tZmNlryA0a/W6o/7B9bIQrdWQFtt1XIR4k66v7qs8RyUpil7YZInpb6t7mzT5ciWKre
 oUf1yMEXbVus6S7cROCrm6fhBoCSUcOMTRSSKZLkFE6E5hlMC1kexwSjmbF0yyvOzr+n9nrj3MI
 h4hugV5w76ki9tR9pO7+wRas0Cmgidg82mAvanmZ2nUHVCvkXShWXcaylvzkYLWfIsGn/NTztoj
 vEAemw/gMaiE4LmFH7jTtSLk2lTKiVWmoJGw1sr2PlLxTXMDymOK0r6bl2whTpZpjd9hj14rf53
 xkNM98i95p8DeweL2DA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX934P0GItTiMf
 ORpT0w2yj35iTcEVSL9fbNJoSdmb5ClsA/pGRAKkoGaj/txvggpn2CLJevQaKW1RXf/Ym37hTvC
 lL4iQbLyebQhMa2qhZmU5kVshVTLZNQ=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b2002ef cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=9lbML-Ic3bjincHAjDUA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: 3ygrkz7jumS5JfOsoyBh1xka4VQgjQwr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065337_113610_C4996F7A 
X-CRM114-Status: GOOD (  13.60  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DP83867 PHY has four distinct power supplies:

  VDDA2P5 -- 2.5V analog supply
  VDD1P0  -- 1.0V digital supply
  VDDA1P8 -- 1.8V analog supply
  VDDIO   -- I/O supply, which can be 3.3V or 2.5V or 1.8V

The DP83867E/IS/CS datasheet (section 8.3) describes two power supply
configurations - "two-supply" and "three-supply".

  1. Two-Supply Configuration: VDDA2P5 and VDD1P0 connected, and the
     VDDA1P8 pins are left unconnected.
  2. Three-Supply Configuration: VDDA2P5, VDD1P0 and VDDA1P8 are all
     connected.

VDDIO is a separate fourth supply present in both configurations. The
datasheet specifies that it can either be 1.8V or 2.5V or 3.3V.

Some embedded board design expose a GPIO-controlled regulator to control
any one or more of these supplies. Therefore, document all four of the
available supply properties.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/net/ti,dp83867.yaml | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/ti,dp83867.yaml b/Documentation/devicetree/bindings/net/ti,dp83867.yaml
index 4bc1f98fd9fe..e78f08ded3d0 100644
--- a/Documentation/devicetree/bindings/net/ti,dp83867.yaml
+++ b/Documentation/devicetree/bindings/net/ti,dp83867.yaml
@@ -118,6 +118,20 @@ properties:
       Transmitt FIFO depth- see dt-bindings/net/ti-dp83867.h for applicable
       values.
 
+  vdda-2p5-supply:
+    description: 2.5V analog supply (connected to the VDDA2P5 pins).
+
+  vdd-1p0-supply:
+    description: 1.0V digital core supply (connected to the VDD1P0 pins).
+
+  vdda-1p8-supply:
+    description: 1.8V analog supply (connected to the VDDA1P8 pins).
+
+  vddio-supply:
+    description: |
+      I/O supply (connected to the VDDIO pins). The supply can be 1.8V,
+      2.5V or 3.3V.
+
 required:
   - reg
 

-- 
2.34.1


