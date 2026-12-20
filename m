Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF18606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 00:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xRGH6Mxi;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NqUk3Fbu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P8mvRZ2C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GGUG7QmzVNYSIURxAmovhJNgmbP/DJzMRqMFKjXcKFs=; b=xRGH6MxiF56i7R
	8CWQSMZiko2r/yz5jwCbk4mihYJh5tZOeO5ZNESMVSLSg0D9gq7qlZPSxocABggILrXiyrrC1w0kj
	YxodUsYUB/Np9RbNtifGEuV+iei95V5xVgOIyqQwXFBEwKHjzi9K9P9fKFiBRv7B5ojhkOQoRgWUZ
	3GfAoGpVCqFqNv7rd/rDYV7meNjWs2qHnxX6cd0sM4sRPpt8UYIYcHhUsSkw5LFzfqO3iu9ttgQy0
	rswZ4WFHhuhyWRh5jsSpp/Cn6T3EwQ6xDhSzjMoK4fHprMC4hLTYKhUzTetH6SruDpeCmOPms5xf9
	eF1zDi+hrwiUGhpzm3Dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQow-00000006wqP-3arE;
	Mon, 21 Dec 2026 00:00:06 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQot-00000006wpj-2oF4
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 00:00:05 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKLClr1011778
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 00:00:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GGUG7QmzVNYSIURxAmovhJNgmbP/DJzMRqMFKjXcKFs=; b=NqUk3Fbug9P2LYQl
	HbgbAMUwpqF7uV8eF7jqS3oEM0ZFGGRf/ni7n/yez+AyOovqb7MBWnAhbtpyA4o/
	u4/CAf+8ea6fhWzeFON+PKdWCC53jmUmQeCZSV6Fm/wCTN4BEc2lCJAQx38drin3
	mqkW3reBTLXDDm6XNlg6AjKKOC1sWxuYtC3aH0B9SInYbWAh6D/96ts2pRH5/htr
	WinjfGON866tMzKDUHi+rFWyH4vrq7MsWNOPOzeUpHvf9MjH33/W5lyphE1ZdwVM
	bwQuaY0Phuy/nkcXZYZTVA9BJh2gglUmaVDdZfpleQ9CK6mmh6CMHjhUIS8Ra/hF
	WqE/9Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8kxp5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 00:00:00 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37d7so908151585a.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 16:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797811200; x=1798416000; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GGUG7QmzVNYSIURxAmovhJNgmbP/DJzMRqMFKjXcKFs=;
        b=P8mvRZ2C8bQHtAEllTENQ0a4/m+9z2pSZ+G6z6FvYDXe5eQPbRsct6f9OeH7z7B4vG
         XJrPbwmPVpdMo4Oj9YOG06yWF2LyowCdfsBDrFcQmg9cHJrF83Axmiqy156qv4Sp02Wk
         BbWSYm5xtWxK8cjbL/J8uksNK6XeR+iE10Gc68D5fuxcyqJ+ZaiJg6T+lT9v3UjWa3oa
         2AmquXDyMTFmR80OkyMNZ4fmxXeRBgnLXoKq767L3djurRQqmEWaxNd2blIk3qzmAh3Z
         Yh+DF9wiGL0+UixxO6ePAS+AkrN3B/7qCIJIvrO8kUSHR9HIFvGfbGSiSE86mlWebvW7
         aNfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811200; x=1798416000;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GGUG7QmzVNYSIURxAmovhJNgmbP/DJzMRqMFKjXcKFs=;
        b=XtgHiv0oItiB+YltyPIznJZvrhsun/CZJSK/9OL6QyuZrzlyRnTK6mBXCgn21nJhh0
         TSCso2qC7fFwhUDyM6c6vFa2zwm1xF1RdRJxUDdxnxA7qDj5D1ePT1DUvAAm6m6rgyup
         Jr4oZoIOxCTLp5up16NL2XywepnccrEAwQuaAmDAKr5mZIrGv8UJJipLto6DYawSMG/r
         9ORuZp+eqhm2q/ShnEctwUznsFPnb+lAJ4/mCO43RAsJCOnu61faPjxKfDakV/XWf56X
         2jGjSH28JoSZZrFX29+ISWr9d1rP4AMr/ZkV0MjlhUitizbqQG4tK25/TgxHSwXZh70A
         ekQw==
X-Forwarded-Encrypted: i=1; AL+hErFZVyWXvU+EM8aRwuJeNAjOOFwaeeMzSmPfQjSGj3OC0DNUsfJkISjms5iYufd97eSawFrWN5OSS2We2uV/kD6F@lists.infradead.org
X-Gm-Message-State: AB4q+uHo+l+Fqzxx3E/RdWEExt27njU948MuQuuTsnWQdqcWnu4KKacL
	hRfDdxQocnHQWUGD4HTeePuHD3hvUNoyghkShh7+3w1SSw5Z6/V6PhSreI/SBRI9cMnBhoX1ZD2
	Gh4TXnp6va6warUgsSZoZ47lXcR6xqQcDZjIX14UKgT6Fln0pS6w8pYoctxDfXsVg4KQror2St/
	++SQ==
X-Gm-Gg: AZFdTZcUqfToPOl0MMYRjUeFzhjVv9er2TLswnB02UtGT/krWQ3G9gqxSCaO+Dbu7Ee
	q3Wx+r4BaJrANcw655cszxgVvPgiFk6OvbyybBI6oeGdo57+aWzbIu0giFAz67VbWx2MQyn0edr
	/BSd2TgyJvEpQZX9o3pnGqTDUIsUxmxGUsTmPetfihiZqHRz/HQPhZqX572M74avNx746bsB8pj
	k1gQlGqfxXi4C1groX20CHLGXuzC45i6rW+SMispvZ3EZjdA5WqibTtHv0eafxygSwp93fZxGUw
	J9KKvNK0iy9vmOjYOwlIQLnHAzTYVbd7Y7XpJxs6Od+kM47xSd9K4zuL285Xq+dZkxRYsJma5A0
	RPeWugoHAV4VW4nBg+72rUpVMHEy6Ujdnt1PnTLfUNocB/8CLH5M0sDygxkSkjA7UxGWaW8M+J6
	HsxhyGJJYPjacoF3FGNfDMfArweNuoOolQYJrVPP6Qtj5K8/dmD5G/NZVTmpafkoxM9F+yXybi
X-Received: by 2002:a05:620a:2946:b0:94c:e893:69dd with SMTP id af79cd13be357-951dcfe165fmr1093596885a.35.1797811200070;
        Sun, 20 Dec 2026 16:00:00 -0800 (PST)
X-Received: by 2002:a05:620a:2946:b0:94c:e893:69dd with SMTP id af79cd13be357-951dcfe165fmr1093594385a.35.1797811199579;
        Sun, 20 Dec 2026 15:59:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9e5b27sm1133675e87.35.2026.12.20.15.59.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:59:58 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
Subject: [PATCH v2 18/18] ARM: dts: qcom: msm8974: add the IOMMUs
Date: Mon, 21 Dec 2026 01:59:56 +0200
Message-ID: <20261219-msm8974-iommu-upstream-v2-18-12882002dc07@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3922;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RS26wH/cTtet5PWraTdbTnOFnS0yNR6n13kYbT+TtiQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKGu/mx5bHU7TMylMZ/unEqwbsYsngrTvgs2j2
 fYlH0zFsFaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayhrvwAKCRCLPIo+Aiko
 1eRAB/sFcs7LTYK5/9b2HdGBe1/JBNzGrdsCVMdkJ/SuJe8Nbv8AXhH5s4koDkVBkVmddOWBiSP
 riFePA6Cc+YjDT55vuG4+VEfCeSy3EFsU7z0nKI0NbCaiLnB8ymhST0A6+3WBLdlxswycsot6au
 9XRNkCyOE+sJ2iHTxEnHgJ9Hgfvy3PYiHfdQwtj8IglKZya3nxyVcUyspAANMTtqM0MjsKR8Mfa
 0bJrNt68WjY7Ox0pvOdaraJAxs/jnSHPab/yP9/x7EzRhf6YWNOlLJhXObJZww4KOg8LFx6Ga5H
 RMsWa0YC713LNdjv77NKnziipAP+vkTXtbXRvgCgTMi3cYfK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: hToWwMCl0NL10H0z16FngdWAryYgSlJb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA2OCBTYWx0ZWRfX3nuai1bmrEc6
 aM6HQQhsoJWcIvGo8Nts3s6wTsZJHG0uFuSHY9S6ZGbNQ/ISapBqqb9RifujX75isYmGzr7H8nS
 tyDGDRtNuvNFRW3Hlq1iIjDS5K2GdBI=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b286c00 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=5oyyMpkzxQLgYe2Amf8A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: hToWwMCl0NL10H0z16FngdWAryYgSlJb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA2OCBTYWx0ZWRfX1M3hZAWa1pGr
 Z/YoS/+5gyUnA7MsLAE3Xuqi8P4QCX0b+AsDa95dRGmz6/UfPNYwDCPcq5uLWYhMBpGabJKiD53
 Wdppr6d5M57j47hRwh5yBYNBDdrpGAyLwqdmbcdrIgtKwph2LVgrohqiwZf/mJTMV3p3Cl4eLA7
 ri7J3Sy/ZpwxnLaAEODRVDRHBEKJepenHiTY2oMhZWvC9RIR91+g4eGtpaCtjfKA3nRT/i5ZpMk
 YF6N7WpPeXabtneAPx81YuMLlvsN42z0aWxY2IPmLOOrz+5lUoAS89CQSQAfNk8T3VGBhhtAix/
 jsToYyPIWVB8XUilAvcKIs6qky41BREvPvcKWbjy/FHgzmwx4B1m50v7EjepWHdLocx6CCq3dc2
 zbLtd+CgL87Trss2av7+V8FlXf+PrirJp7QpSSNJi4KGJH7tT/OgHiODij3ApQqfG9zbhAfp/Oe
 W/e5VdlyqSuEZxzLWxQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_160003_856106_479D2410 
X-CRM114-Status: GOOD (  12.02  )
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

Since the switch to DRM_GPUVM the drm/msm driver can't work without the=0D
IOMMU, breaking display and GPU support on MSM8974 (and MSM8226).=0D
=0D
Describe the IOMMU instances and point the GPU and the MDP at theirs.=0D
The display and Venus IOMMUs are TZ-secured and follow the MSM8916=0D
qcom_iommu convention: ranges points at the context bank array=0D
(base + 0x8000) so that context node offsets equal the context bank=0D
indices. The GPU SMMU is OS-managed and is described as an arm-smmu=0D
instance.=0D
=0D
Tested-by: Micha=C5=82 Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola=
 Moto X 2014 (MSM8974PRO-AC)=0D
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>=0D
---=0D
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 74 ++++++++++++++++++++++++++++=
+++-=0D
 1 file changed, 73 insertions(+), 1 deletion(-)=0D
=0D
diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/q=
com/qcom-msm8974.dtsi=0D
index e405cf754c57..6b50782b22d6 100644=0D
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi=0D
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi=0D
@@ -1969,6 +1969,8 @@ mdp: display-controller@fd900000 {=0D
 				interconnects =3D <&mmssnoc MNOC_MAS_MDP_PORT0 &bimc BIMC_SLV_EBI_CH0>=
;=0D
 				interconnect-names =3D "mdp0-mem";=0D
 =0D
+				iommus =3D <&mdp_iommu 0>;=0D
+=0D
 				ports {=0D
 					#address-cells =3D <1>;=0D
 					#size-cells =3D <0>;=0D
@@ -2136,6 +2138,28 @@ mdss_dsi1_phy: phy@fd923000 {=0D
 			};=0D
 		};=0D
 =0D
+		mdp_iommu: iommu@fd928000 {=0D
+			compatible =3D "qcom,msm8974-mdp-iommu";=0D
+			reg =3D <0xfd928000 0x2600>;=0D
+			#address-cells =3D <1>;=0D
+			#size-cells =3D <1>;=0D
+			#iommu-cells =3D <1>;=0D
+			ranges =3D <0 0xfd930000 0x1000>;=0D
+=0D
+			clocks =3D <&mmcc MDSS_AHB_CLK>,=0D
+				 <&mmcc MDSS_AXI_CLK>;=0D
+			clock-names =3D "iface", "bus";=0D
+			power-domains =3D <&mmcc MDSS_GDSC>;=0D
+			qcom,iommu-secure-id =3D <1>;=0D
+=0D
+			/* MDP_0 */=0D
+			iommu-ctx@0 {=0D
+				compatible =3D "qcom,msm-iommu-v1-ns";=0D
+				reg =3D <0x0 0x1000>;=0D
+				interrupts =3D <GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH>;=0D
+			};=0D
+		};=0D
+=0D
 		cci: cci@fda0c000 {=0D
 			compatible =3D "qcom,msm8974-cci";=0D
 			#address-cells =3D <1>;=0D
@@ -2191,7 +2215,7 @@ gpu: gpu@fdb00000 {=0D
 					<&ocmemnoc OCMEM_VNOC_MAS_GFX3D &ocmemnoc OCMEM_SLV_OCMEM>;=0D
 			interconnect-names =3D "gfx-mem", "ocmem";=0D
 =0D
-			// iommus =3D <&gpu_iommu 0>;=0D
+			iommus =3D <&gpu_iommu 0>;=0D
 =0D
 			status =3D "disabled";=0D
 =0D
@@ -2212,6 +2236,54 @@ opp-27000000 {=0D
 			};=0D
 		};=0D
 =0D
+		gpu_iommu: iommu@fdb10000 {=0D
+			compatible =3D "qcom,msm8974-gpu-smmu", "arm,smmu-v1";=0D
+			reg =3D <0xfdb10000 0x10000>;=0D
+			#iommu-cells =3D <1>;=0D
+			#global-interrupts =3D <2>;=0D
+			/* context faults are signalled on context interrupt 1 only */=0D
+			interrupts =3D <GIC_SPI 229 IRQ_TYPE_LEVEL_HIGH>,=0D
+				     <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>,=0D
+				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>,=0D
+				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>;=0D
+=0D
+			clocks =3D <&mmcc OXILICX_AHB_CLK>,=0D
+				 <&mmcc OXILICX_AXI_CLK>,=0D
+				 <&mmcc OXILI_GFX3D_CLK>;=0D
+			clock-names =3D "iface", "bus", "tbu";=0D
+			power-domains =3D <&mmcc OXILICX_GDSC>;=0D
+		};=0D
+=0D
+		venus_iommu: iommu@fdc84000 {=0D
+			compatible =3D "qcom,msm8974-venus-iommu";=0D
+			reg =3D <0xfdc84000 0x2600>;=0D
+			#address-cells =3D <1>;=0D
+			#size-cells =3D <1>;=0D
+			#iommu-cells =3D <1>;=0D
+			ranges =3D <0 0xfdc8c000 0x3000>;=0D
+=0D
+			clocks =3D <&mmcc VENUS0_AHB_CLK>,=0D
+				 <&mmcc VENUS0_AXI_CLK>,=0D
+				 <&mmcc VENUS0_VCODEC0_CLK>;=0D
+			clock-names =3D "iface", "bus", "tbu";=0D
+			power-domains =3D <&mmcc VENUS0_GDSC>;=0D
+			qcom,iommu-secure-id =3D <0>;=0D
+=0D
+			/* VENUS_NS */=0D
+			iommu-ctx@0 {=0D
+				compatible =3D "qcom,msm-iommu-v1-ns";=0D
+				reg =3D <0x0 0x1000>;=0D
+				interrupts =3D <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;=0D
+			};=0D
+=0D
+			/* VENUS_FW */=0D
+			iommu-ctx@2000 {=0D
+				compatible =3D "qcom,msm-iommu-v1-sec";=0D
+				reg =3D <0x2000 0x1000>;=0D
+				interrupts =3D <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;=0D
+			};=0D
+		};=0D
+=0D
 		sram@fdd00000 {=0D
 			compatible =3D "qcom,msm8974-ocmem";=0D
 			reg =3D <0xfdd00000 0x2000>,=0D
=0D
-- =0D
2.47.3=0D
=0D

