Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A525E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 08:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m47DYv8S;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVXIg0Xt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IzvKjHb9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A5BGncpg+5oSlU3BOlO1j5Ab47MfoAn1vr1LbCltqRc=; b=m47DYv8SrGkPeA
	YTBefHPEhT03hedLpL5qOHSX3+4xxlMvIGcjGC9kMjhEBgL7z1fSYp16t+TAGX+hTnYRhQi4Vcxra
	3PmB8hupKiKmKbtdXH+A+S6pw4W5AUzgbjDRSzcrdY+y76A5q8xx7NS5oKdXHx2gv0zoqYWGiSq7L
	KDgMyqmbrW2xB6iV79yR1DAkq1usVjzDOPDFth/9aiWKQfImvgwcsKzhrtC/B1hJw5E1C0qmO08KN
	mJvuADewO6G828kSlbC6O5A5TdvIizvlgczul8kFjhr+ycCkfFvMdRa+IrnLz9X1kLn8fcTjdSH0n
	DIZPKSL6qNDwFA/F/XDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhjfg-00000000YQ9-1eIX;
	Sun, 27 Dec 2026 08:32:04 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhjfa-00000000YMs-1aC0
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 08:32:02 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7wh4G724797
	for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 08:31:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A5BGncpg+5oSlU3BOlO1j5Ab47MfoAn1vr1LbCltqRc=; b=NVXIg0XtaI8sFV+/
	FdHJsBGIVFWWJZU6O2Grp19EAqx9C6ZaUgaaqQJP8HdcKC3ivBw9WzVyv18c7les
	Bl2518OgE0UlE8wgrSP1D409lVOGLcCeVnFJ1MMVWpg0HMMOIV3zrnmBlORTnoXZ
	EXSOzrbKizfF2akFJRblZeFq+DFRjkV4KqCxcsxjlQaDoV3dq3Nr2XgNILhVoWK6
	NspIKkDa4k21/qwugieCnJk7mQl/04VvgFNCek2BWO0s3/K6O/Vt7veLHbxJ8N1B
	fS2PxMv05IEIKF9QC+OQyy389j+A1cm5tHUh36pEibUzxXtRPLpW3VRdAtzy30Yn
	/rTYpw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh27w4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 08:31:57 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fbso726193185a.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 00:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360317; x=1798965117; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A5BGncpg+5oSlU3BOlO1j5Ab47MfoAn1vr1LbCltqRc=;
        b=IzvKjHb9jrYVzRX7JnBwzPhjlsP/ajMs17HUoaTqRSuqmdHavbSoPhyEx+ESa9OOF7
         zZ/gHUYi35zgfJGtld/2AJ6TyFO0mmv3FMovTNq/+aCZ4ebPLMGXKJNKvf2IB4O+i06A
         QN5g6hyJczdhToYT8dUh84NBa5ONeOLYOaCdz+5UYk+1r0UOSGuGh7I1Uvd/PqYAI82w
         o9HxAN6mdvufID047GJ8HmDzTEO+PpLgrs+Izh81Dc8QgCyQPT9w73kXIitBuwCZ556H
         B0k91HrZoAnPWGmTlmqgO6h45Y4BKY/c4uSuRE42YKjVmjpkU/O4Ka+7lCFSTP2/RcvS
         IS5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360317; x=1798965117;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5BGncpg+5oSlU3BOlO1j5Ab47MfoAn1vr1LbCltqRc=;
        b=Q8+rVbyRZ2GBSo05lXFwtBuW9yndjp7+beshdxUazJ+iVZ49Fj3v9NCzJ7J+UV3x5P
         3K3n6A1UD1JVrXqJ9C9CVoWrq289DkFBPRXhkSByeX6fJqKymB7EDszRJG6N8Sf4THTH
         jQChJu9Ae41NKCA+L48Zbe8CXCRUHIBlpIGFLbRyDHOVwg/RwoGyuFvKL9O5jtEBZ0W5
         olvHAGABEKyUdNG057pttybmPil1RUrw65ODElHRRaHRphaWyzRBx1A0bSKPFtJvywSV
         BAw45+mf7Z5svwgyy0TPR6ugE7OILwHlA9LeMdhteGdwSUhLo/NK1gM42o0edH/37uQ2
         3ohg==
X-Forwarded-Encrypted: i=1; AL+hErHsGY7z48W44wHpiP0ra8T2FEucXacvzN/iKeg4leG7y3hujBkXceTfvc4sccdzbfrxnNLU1LDXG2iXpJmoizyL@lists.infradead.org
X-Gm-Message-State: AB4q+uH5TcvsxTV6T096NEiORcmzTcLgoq/oIpLlRSFdGnSgN+LFlufM
	2CY8Jg7CsLlxZ+OXgCEzZu69nYv0FzGv33mITFeqzvpI/v+ZILcwV4pvY0+QkGgtdkYVvcE6EL6
	i95KYkAOWRFZ6HQRKtrb2tNihFsNm+JBnAFbuT8xwMJ79b7Umbp3uX6JIoFTBnrWddANYK4fgis
	+t5Q==
X-Gm-Gg: AZFdTZeZVXkcTedMBAg73HSwmxzY9mK61m15ml6wet8lrOU6L+2uZSbBX12v3uqRNDk
	8SsxkL2gfjm5tR5+v1Ithd70MyvHXOgL3rILyYhZ2G/yMThTiF3Ye0wuGydOz6rYmFjoC5eS2mf
	W4qo9EVuYxCA41eDV74ivA7V82BcmlP6KIXewcyBiO/Dnlv1z82JpY0nEnzQEwbqs9i3WRHf2J7
	1JAjSW7Vl6Ern16Q5XO+oRbt/DY2sRRGX8m1eVsDOgnkBcLQ2uIUcwTvxoi69tRaNKtCJkKSKIY
	4TWCmLUnKOXEk8nk3uDIqkppPB8NNZWCUI3o68BjD5ejNxcxFVPfxvn7N5E3+TUzvO6/2vjs7UX
	7aAyJASemJA2gspRGO9LPQeIxZSl3vTXMWzP5O8/MpECrfLnEB/+AAldCIjGSspJba7GeIVZOf0
	VMLrMigOqPqxBCZMMOrrCW1Ye7enw1lQDPkKuSgKcK3Fz2ESWJYOB3Dp8w2eluBSXQrvDwBR/k
X-Received: by 2002:a05:620a:c42:b0:94e:5529:5eea with SMTP id af79cd13be357-9562bf08157mr2923991485a.58.1798360316615;
        Sun, 27 Dec 2026 00:31:56 -0800 (PST)
X-Received: by 2002:a05:620a:c42:b0:94e:5529:5eea with SMTP id af79cd13be357-9562bf08157mr2923988385a.58.1798360316129;
        Sun, 27 Dec 2026 00:31:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:31:23 +0200
Subject: [PATCH v3 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-sdm845-slpi-v3-5-7c8e1e575302@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1499;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=J9PdNyj+3tJ8UMopPcbGersr9b0fhplgy6ll9Zq/U/0=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bBmQe6n3R3WbMeUHAsXSHWkyKUM9dvqXNQBefbinfrl
 gf8W83VyWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJdDOy/895H9TPzzih+K/d
 FqfvARNOp/79MSs4VdTYQjpQlZvlwCWzN24KpyP7K1UjVOpTzzDPmybiXZm4rynuk0xP7/n65Kp
 bd2Tnv7z9obX+e01MULaL3t+APqVp58KKDK+WKltVNRo/WPnNOPiYXafdw8b17zco8rw5L3ytZq
 piW+Q9b/WJ7B8D1iV3sCSfNX7p5JG8PU0gXb2Y2V/j9IWEHmFW87DU1adVZP3+yL88usXnS+eqr
 5cPq/zxW2YRul/F9UanjlG7Yv0kLakb15VuvghSWeoxXbL0WEPyqn++MopXo38taHWKY3tdvvLD
 9Y7zncfZ89UfXTpmoPyq5Ogc3kvi+nVp0yM/+s94xswAAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX/OiHkATixpt6
 EOXvhOGF+TXBB0dXjHOwxhm3VpbSJ0bcojv2UgivyWu74sxcdETj6MlT1MCXK9MDvZuyQskCx8w
 bLp/HjM6erHn3BbChnaqp1p51rTOS3F8PwRRnVGGGPXoXQ1fDNH/4c0LselvkSx05GPYSLp8mWm
 MX8vm48rh7acADYbJVQeCZ+/K3/TitxrYdl+U1q42MeA/Z+kJypgpD65DpzF/JsCKQfe8NBdk7l
 TFz2RFTuDXYZa9Oi/4RoZmWbzPf5eGUiv6w4OexWBYc5oBFHynfRfNqt6oYsDZyiFqxc5bpfj6V
 U6ci1YwxYrUNvnvHMf5ncBj8JF19ae9h8ZyGPZ7CeYuj1/bb8f0e3TQnrJc1mRiwREwQ9tTLfHK
 mUNWTtsE5gB+o4d6Ty9jBFJe+f/uuIzJFnlhvEpzS+e4v0vTZrV0uau9p1Bw57hUxSX+9x6F/i6
 ecUqM4OZkC9HuId3/tA==
X-Proofpoint-ORIG-GUID: kVUYszJkoUmGyUYFU2CsJT0ILxYbdkdI
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b30ccfd cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=6Vas1cs1LZNST9M3KfcA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX5QWmt75Vxgdn
 O5qZptQSF77yHO/Zkyz/gmm2lMczftt64M5XpG8k7H5fXfEwr5X5ciFCiKDmFlyIevo8ne28Jco
 0CwQyl9/w90IpkaPQNTNOahQb3gavwE=
X-Proofpoint-GUID: kVUYszJkoUmGyUYFU2CsJT0ILxYbdkdI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_003201_134155_14D4BF8F 
X-CRM114-Status: GOOD (  14.37  )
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

Enable the SLPI on Primus. It needs a memory carveout. The firmware is
relocatable and the Windows packages only ask for a 20 MiB region with
1 MiB alignment, so place it in the free space after the GPU region.

The firmware is linked at 0x97300000, but that is inside the ADSP
region. A dynamically allocated region doesn't work either: TZ refuses
to relocate the image to 0x9c000000 or 0xfe600000, so the carveout has
to stay at a fixed address it accepts.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x-primus.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
index 2311c5fb44e4..d6c09e351d4a 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
+++ b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
@@ -162,6 +162,11 @@ gpu_mem: gpu-region@98a00000 {
 			no-map;
 		};
 
+		slpi_mem: slpi-region@98c00000 {
+			reg = <0x0 0x98c00000 0x0 0x1400000>;
+			no-map;
+		};
+
 		reserved-region@9a500000 {
 			reg = <0x0 0x9a500000 0x0 0x600000>;
 			no-map;
@@ -644,6 +649,13 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&remoteproc_slpi {
+	memory-region = <&slpi_mem>;
+	firmware-name = "qcom/sc8180x/qcslpi8180.mbn";
+
+	status = "okay";
+};
+
 &uart12 {
 	compatible = "qcom,geni-debug-uart";
 	status = "okay";

-- 
2.47.3


