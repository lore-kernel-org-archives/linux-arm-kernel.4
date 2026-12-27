Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C77606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 08:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xg5dNuAN;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Utj1iJO5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AxD9ZpkR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=S8+ryGUIVscSdN/srwPLl865kRYYh9AqMk8ikz4eghw=; b=xg5dNuANWBkBFl
	tQJxgHvMDBPGl1jVgTjnsj9Ql/cwQ0nI1CGWwy0+7QgIx/te/8sR+k+BTFLefFHi/Ug1YcvOd7xPY
	B4Uro7XG0aVkx0mF587uaQg4TanRkUSP8pNlzGo6EFDFLvmiQ+lKlwecS5SA3Dwc9+U+Y74taU0HR
	/2XXI6wcg4usQ4PL83dBBIRp6mxlpy131BZ7pZTXtSd7ajOidge/STad1KwwfgLp3vSYiDMrErE3S
	KbaLJFgn8v/4p72gBBtzWt/Oi7sqzq/qG6HgnNdl4kpWlsEEFWkxl7gY+v5HGzPE9pVBWAW2s7Fl4
	QNV65CW9Ekn7wmgUdpvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhjfg-00000000YPi-0HaD;
	Sun, 27 Dec 2026 08:32:04 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhjfZ-00000000YMS-15TF
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 08:32:02 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7uk3j1811567
	for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 08:31:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S8+ryGUIVscSdN/srwPLl865kRYYh9AqMk8ikz4eghw=; b=Utj1iJO5JWqzBzdq
	1ZlgBDb9NzdQoG9EqdLzdzWFISop1uKZbbVg+fMh481ttp+DD4Z0dFFC1iU/l0Jn
	2kkEpIzqd7xvoN5AUtvj8jxuMuEeVKbdDMsSTpF94ZhTx0mxSNE/IRQZPyhe0oFW
	gaby9JNr2YRdLmB/G1wuccqdiZPwptnen71EB/WnIX8B3x9FbxB1PCCkbh2HB+y1
	ln3BZBeAkzNXIc6jI042gOGdSH1F/LPHpASnZWK4mAldx3qfX/tkVxXVXfgXaydM
	dkFfJjoOcfnNXlPtWZDBv1ClYxeyrXfI29tY0KQxyT0ABjq4oHV1g3xRK9iB5AAa
	dzyD5w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp2d21-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 08:31:55 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b0b5cdadfso984967085a.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 00:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360315; x=1798965115; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8+ryGUIVscSdN/srwPLl865kRYYh9AqMk8ikz4eghw=;
        b=AxD9ZpkRuqVqQs5NT9eZ93/rVWy82PpLgXfd11UA5p13L0egN7rFB0d4mNkcPx8SWQ
         RgpAFkmwP94fa1DZ+rfH33vnWTslrUSGnSw1yBz/gxU+yo9ynyNtW938hfIPoDXb2AAu
         L2CeYClJM+4pDYWEOYoYEB+0Hs+QiWg9jeCMZxPFjt80BDiW7+SHCQyCshcINdZgS1hp
         yf4Zb0hjGCWzgYB6IYUiJoRu6y+5kZByuXctNynxvJGC9oGLU2Q+octTnlzk9kASev3q
         X4D/bHxk5ykhFNi/1swqyIBPjdDJRrD15X4mOHQb6PehnXD6e1gFa3O+mdpFJSBtWkq0
         c84A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360315; x=1798965115;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S8+ryGUIVscSdN/srwPLl865kRYYh9AqMk8ikz4eghw=;
        b=bVyGm8j+/Q6nLRSKNUAJh/rETFJzPv1N7jj+FdUh3IshcUdfgGcP2FkIIv8xkpYMTq
         LMCNUveLUsiDzxr75pPig6Xd4ImWZTOUGUHNTNjFYRu48mog1j7z0nkJMTw75RVPFZ3s
         RyxMhyE4Q8hro2mA34q3MIZXAbHWexT4azT2bHNIp1Gj1LUHzBabGFHEdVJ6K9U635ep
         X/jrar2QvtBYZLPB2jKNhgdx/V4gz64EVNtkdsW7bnxhxcdS4VhKXWmdHJA7MnMzkTgM
         2o+jwNkJSPWXUG5QQWmTPfDzVTgqx9FQP3GSiHninb38JXvEAx2vtRDfrMSoETLPE9o5
         zAIw==
X-Forwarded-Encrypted: i=1; AL+hErEHzpYgZ1pTRHRJg1Ht2TfLSPCUsUbD632Q5aui2XxYx1KyiNJ7J2Jd8vNdUb4bpF9GredTAyXmPVST+Q9pzYea@lists.infradead.org
X-Gm-Message-State: AB4q+uEHRqPFw7z4b/tVRAO8Eb/U5wh2DAct1g/US/WCwVWpJIqaBP72
	D9gB0qMBcFik1eqoAy2UNrPxlSjOkWh36cKvFxPCpGsL97jXi4+Nui53RkyMHo5PJQbuert8j8p
	kGdXYlPuYOFaKTsR612GXqREWDC/utavcn8s0QCs+GmBSpyOKDkXrlW+3h+Vt5cd11jf8eNhxW5
	/j8w==
X-Gm-Gg: AZFdTZecOjsuF3BodZ9Sk/tF7xjZv5+iVpGl1E9XP5hUYZDwxJb1QmGQb2wj1h0zr+N
	heEk+VdfAJnJ4w/IhoxOlgsYYfVyTzpkiNNgWkcTWY5OHcHtiFbUTInaR1SWlxufhEW05SzlQro
	Oif32oeEGK9CGmCnXT+C85x7W13JkfdcMrRxrOt6IJBTqLjEl0JcSLf4A1ckfRMcbgG6E+crMyX
	kMh1cYAoq8SjsjwRfzRcGHOEjP8xfdeGZdnT4RyNw0HfhTXApf+/qm3XcFNBf0jS0kZHr2ingr2
	OGdF76Cvbdz5loLmckhlZRUOesM1zxMLKs1fjGlcluUc2S/P4N6ZLYkeGtwOCSHiPaVNnS1sgE0
	jMIsAiZZ2Q9MfcfHFqEe2arVT3e/nTXEJBdYO4je11xYnRKwzKojn7V1pZ8RUn1CIqLfev9rAW+
	7U3gjsAPUj0gK/jkIiF8m/WhAp2fN5n95EAXEP7w4fEBdUX+dJVYrL4fhSIeEidmw6b/t7f+zp
X-Received: by 2002:a05:620a:c41:b0:949:b99e:1d6f with SMTP id af79cd13be357-9559b2d28a7mr3014917585a.0.1798360315022;
        Sun, 27 Dec 2026 00:31:55 -0800 (PST)
X-Received: by 2002:a05:620a:c41:b0:949:b99e:1d6f with SMTP id af79cd13be357-9559b2d28a7mr3014915985a.0.1798360314586;
        Sun, 27 Dec 2026 00:31:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:52 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:31:22 +0200
Subject: [PATCH v3 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-sdm845-slpi-v3-4-7c8e1e575302@oss.qualcomm.com>
References: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3026;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dz/EVjN0UIQNbHu6kbJ3GeWtMRWd7yXjT3ytbPMwE+s=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMMzfYMER639FU5jpdJOmSMrquzcC2NvJfnsOz
 9otMXESVeOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDM3wAKCRCLPIo+Aiko
 1Wn+CACuUcbpKJA1SIOzfg6JOkw/0NQJz+JjaPlZOnZtkAhvxAKf2930idorpbXhqUjkqwt97aT
 lJpxQeSGmfbEFPttQig7/rb5ztS37z9Ktredie4itTI7C7nLczkC9PJPtgalxLZn7lguwC5OCId
 2LPNgkhEmv21H/sO61IJN1bKH4af/R1qtHZ8LKynmg3Id9l76ESYy9f+LofopuUS4Lek/etxRSh
 2gab3L+xXtHUSE3iIX3/DGQwmYA5CWtNgPh+51GCOlS3ThKPRwld79KQ2jNea01TRPr09mLgBBx
 h6BCeGygJ/Ouz/9EmxPOiAxpZ1J6Nf4KQBfbaK4dU68wpOud
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 9X6CFgz6Sup081dHWac0XV9qtvwjt6wN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfXwEFvfVhS1R4L
 1fJH6hlDsaRiWBgfHdCa6ZDlRvgRPICdxN/bCa/d9OzKOfw3pl3ias5YqPv9ERMoZUWDWuBIlSx
 /8w8T712LS2FnscPwUqYn55V1O1EsUA4lJ7pAqKJGARV5QL3OgC1RnHifZHnNNONhY3kzWYJ8J4
 OO5ViPZitIAcR5osjOqRo4jJXIw6J6JDBccShdECR2DnLbAh7t97c+D4X15YfoBsl0QZ/zf8J8j
 sOHaC9LUn6UkwyLtSrzYPn5YuqfKgWz1lrPSXgKaW1auHI1BqH7/t6QCGbja/uRo/caja9L8PfO
 Zy6BIy7GlKgXx5bAovoGoyLpXEuJJxPtyzDm7e1nbpIJCDJHa4Za9nexXY27r8b/zYjAtxHNIMb
 UTNt/y1pkcfd4IpUmGAdTaPCz6GESAagAuW009tuyct8UgsjQyE9uja0f/rktjI/TMzdpgGiAaZ
 ieUJxy2+n+A9FPJqA3w==
X-Proofpoint-GUID: 9X6CFgz6Sup081dHWac0XV9qtvwjt6wN
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b30ccfb cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=sO6z74UmM8PaZcTTbYUA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX2ZZ08I8WDFpy
 Vjgu9X6aUiLc20Ygn8CqD5bj8D8xS6Zi19iu9Zmb45J1UrIvfaeiGNJKeo7e5lQTI3La5K1h3yp
 ySKqyu68nAzHDdw95ytUN2qC2pren0k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_003200_959967_5B4E0F3A 
X-CRM114-Status: GOOD (  13.12  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
which runs the sensors stack. Add its remoteproc node together with the
GLINK edge and fastrpc compute banks on streams 0x5a1-0x5a3, using the
SMP2P edge already present.

The address and the coherent compute banks follow the downstream
SC8180X and SM8150 DTs, which place the SLPI at 0x5c00000 and mark its
fastrpc sessions dma-coherent. qcom,non-secure-domain matches the other
SLPI fastrpc nodes: without it the driver only registers the secure
device, which the sensors daemon doesn't use.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 68 +++++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index a7485b62fe3d..536309f11fbb 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -2525,6 +2525,74 @@ glink-edge {
 			};
 		};
 
+		remoteproc_slpi: remoteproc@5c00000 {
+			compatible = "qcom,sc8180x-slpi-pas", "qcom,sm8150-slpi-pas";
+			reg = <0x0 0x05c00000 0x0 0x4040>;
+
+			interrupts-extended = <&intc GIC_SPI 494 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog",
+					  "fatal",
+					  "ready",
+					  "handover",
+					  "stop-ack";
+
+			clocks = <&rpmhcc RPMH_CXO_CLK>;
+			clock-names = "xo";
+
+			power-domains = <&rpmhpd SC8180X_LCX>,
+					<&rpmhpd SC8180X_LMX>;
+			power-domain-names = "lcx",
+					     "lmx";
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&slpi_smp2p_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts = <GIC_SPI 170 IRQ_TYPE_EDGE_RISING>;
+				label = "dsps";
+				qcom,remote-pid = <3>;
+				mboxes = <&apss_shared 24>;
+
+				fastrpc {
+					compatible = "qcom,fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "sdsp";
+					qcom,non-secure-domain;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@1 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <1>;
+						iommus = <&apps_smmu 0x5a1 0x0>;
+						dma-coherent;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x5a2 0x0>;
+						dma-coherent;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x5a3 0x0>;
+						dma-coherent;
+					};
+				};
+			};
+		};
+
 		remoteproc_cdsp: remoteproc@8300000 {
 			compatible = "qcom,sc8180x-cdsp-pas";
 			reg = <0x0 0x08300000 0x0 0x4040>;

-- 
2.47.3


