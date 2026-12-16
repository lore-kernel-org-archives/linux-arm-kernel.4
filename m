Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E233606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tq7M17nh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kvnf1zMk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NW5oR4E2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=; b=Tq7M17nhfOJ8gW
	3yyqdDhPA4jd1M5kv1maTeC/N7Z1nEw45/GwLMbHkARmWzbLwOFQTjKV4p2PWc+wSFlls4q3C0+1Y
	4udHmcm0KXcdN47fF2mMV3SLqSL9ZV7YsJITOpqoBrZkX7waTZjyrDDcPSocsKzIoRShKQRni29wq
	WkgS1/GVDtCBH8C/zivw/xpt23mSiw/Y3XZFYNWMeKsZFAibUGCOBHpzB6Pbi8Saa7FzirhnxyZi4
	P6Z2X5sQTeF8qcmUcBmgTf95JwzhAPlwcqdiQ7Z6W4SB5ighbs741lf1S3XDErpctD3SeBujNwisS
	tZqzNwjJ7x+yx+TyFqhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhR8-0000000CScu-3XSZ;
	Wed, 16 Dec 2026 05:20:22 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhR0-0000000CSWb-1sHB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:20:15 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bQa13734199
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 05:20:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=; b=Kvnf1zMknpKJRHbX
	XlsoMKTLrddprGqHACEOygT7JNHBK1XQGEbCoWzwUqQ5ZuYC0JN9XLI9wEurTfgZ
	mIwoiZfWIsmt/LtLFWVglcM0I9mdwLewehLnCS0D91vy2WJr9eeSA83O3CNlMsVs
	QpLsFD7YgNdKki2MShULyoedRjP+aHNNvGgnjYvwD7avtUEYqvxWEB/EkTGcOXpT
	sRFLDvVsgHDucFm+uopcBUOM3U3BF7Q6Gf1PnadWGT+6zYcozvdpNSl0x9guiqJF
	7vmYqjrFVpc5/RPCCuZ1aXdf52oKQtyWgpLkFbs4cDi2pyl+er7ADvtfEVmDvLbo
	yHmSIg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yyb89q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 05:20:13 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1abe80f8bso1360012a12.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 21:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398412; x=1798003212; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=NW5oR4E2CXMJ4W2deJLvYp/NpyIo3gmeEEdGgmbhBb77X1UR4oBn96MWkTw2MSJsAv
         A3zY9LgDhAvivq4MBw0ilhY+6WLPlcMPm5GLeWbCa9H4DCmVSymNMowf/4S5jeeSZYGv
         J26ccigIC3xuxbK/4hfCfNcKABxmaUuKHjWIWv8MrO76lwfMI6zhi5oQ03VDh0hUL7/A
         5s15ydL6jVEm/vOYxZCErmjJu1+m3hOjaRBXOePt+3qOAPQ+VF0gTJU1JnSuTKplU4om
         hL+j36GhYFrfuv9585mbrxZV6A1qLx+WY9YHMD5/8odX3SPsvAKWpe588sTJscGfLitS
         yz6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398412; x=1798003212;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=rmT3tOUXGH2fJGISaofjURNO9LdqCdUxw/mtrD7zJljtuBRvdHwFxQQstSK7jJe8It
         e/iwhT3/7Wy9u0V5Ee3jgPj5sl43u4xpxVjsJxbLyW0xhtfZsbwPy6WwfL3vmmVIWj1e
         QgZWngk4oEssG1bW15N076r0FH+oTIYTtkBZi6JE2CkaFQT+cU7E9nO668VqtpRp+1M4
         N/TDHe9jxx4GFia9+KCvhsIHZ6LoI1HS/5nCfJIpG+mtRZbwlc8rHPNmUcoe79zeZ8im
         efgosc2lEzuvPhQJK5pQKQ6hHhAD+WXkyGplTnI5Prg2CLqKx9mADwb5tldDCP4AYteU
         QavQ==
X-Forwarded-Encrypted: i=1; AL+hErEWZ93S1bcTHtkJlw4zxiM/wzM7BMkTDOHvLMz4oHh83qMY25yfNhNXfG15X7XFCaWBNvIthpDc8NTmENPikWy1@lists.infradead.org
X-Gm-Message-State: AB4q+uGD3XuwLF/5Uf7iqEcqpP5OCVG1COVav1h7Hag10B12SlcMVLOU
	I2DdWecpyRLNVRnwbogsAnaSXdTl5U5yFESc55KBdrb/e1uffMc579C62oEpR3usSNTnrrrYjY9
	jDmgbu4PuCqc+Y+7rHfkmaPx6fJp+/KY3tCWeaPn61P3E8aSoIDzrQkFMnMIIrsKP1OQPjONUUd
	Esiw==
X-Gm-Gg: AZFdTZehsO39HRyx9u5engkhIiemiQE5ts/hJm6qDsnDbWakWHT/BiqRMrtLPX2EHZH
	Ip4/GeA2gaqoExGba5QRUOpF/UiBotOt54h/Sl8OocbmNJ2rIHCieNX45L2zJhLiCzBmsc15wz6
	N4QY52hP7EwlDsEGyvslxT/iioueTuEUl3E6rA4++zCyp5wdBaN7IabiCTmhQ9iG+yL0s2/jWYh
	sbalN2z3z3Olcs1Y2A5Q9c7vZXRhx2ggsStVWGt2Jw4jhLZnAdFruA7vU65j5el0R71+FjrSHCb
	4VckiiqmdWTvGO6rtAO39IpRZLTmB+rZMHhbGgfq0a/Vc7j1nBgoCTyb6BUaBQjscMEFIimYSSy
	UxKJpvJGnw9aF6ZqYvVimZ1rDsJgBz6uA/fm6kYplli3vo4m4jnO4sggL9s9XzYOvdAaO1uhjQt
	f6Q4Mf+kMr++Pges4WhQZilHB+qXHcYW0GKlqDt529Q7hgBpOVHA==
X-Received: by 2002:a17:90b:52d0:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b94602e664mr1647314a91.15.1797398411990;
        Tue, 15 Dec 2026 21:20:11 -0800 (PST)
X-Received: by 2002:a17:90b:52d0:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b94602e664mr1647288a91.15.1797398411404;
        Tue, 15 Dec 2026 21:20:11 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.20.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:20:10 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:58 +0800
Subject: [PATCH v26 8/8] arm64: dts: qcom: lemans: add interrupts to CTCU
 device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-8-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398355; l=769;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=H7DVeAEbHtXjXTSFqCLHvC7U2tJyZH+fovXbYP6ztKU=;
 b=rkqpOxU1QMyCWJJmfU4G+s7PA8FyHpRRlGJFttSqGo6XeA091j0uopbAl5IYY1sPl6zAuhWXK
 Q0PTiYopM8qAW3oDjYsfCN2ugScfP/hiH2U8Mcg/0xL68ZPSFoarnA7
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b221f8d cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=gBkj9RZkAcI1HbXH1KoA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: -hFRZ61OcOKBDMXjmx8H3VQ3kS685Fd0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfXwTyTM80h6ZWg
 L+bseWBeSSTLgJH0IHFk2dUFvgymYuInzWmSuO5h1K/y75AlaHfdg0aGqpex6Uokf/vxJA9CPeH
 GcEU563FiQV4djNqMRle2LU7tajYcxibdR103jgm3CnreZFr82nnFJZRRr1NnVF+fODLigh3myp
 c5/c4jyuTRtcXwg3xGPoRHKtS6l2psjNzJM3yYW4YpylKviO0Giu3BGSl+C2MTAPCyFdNKHpull
 NHel2w5Bx8fGVcDre0pSoU2FynZTTa+d4+QZI718H5cLhaXVJpjzHzqaVUoMGRjzvCLiCGGgVYi
 v0xvKW7uK5S00hd2wmAkZAa+0V03MR5ZLlpZRAwqLH+14C2SwitbZlLcoGU8Lvs59d/gLq7Udyb
 nNSIWGOfiOyvOJM4OceWWmG0Mk9fkk77E1gnSGlSLS/nq2ejWBcbFXzzc/yCpxHKFmKGJVqqacf
 LfXS/7ptJNlRcsEDcyA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX6xjfp0nlSsj/
 qM8YQ8FPs5SEMySYabq9Xj46NG+oYNV9I7AWZWAzsLWpd+6vBp3m0Mfn3opb4MPxdZOPiymA5//
 cG3j1Mc446Rpn+M1WnBFW51A9Al1UJI=
X-Proofpoint-GUID: -hFRZ61OcOKBDMXjmx8H3VQ3kS685Fd0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_212014_610549_297E13EB 
X-CRM114-Status: GOOD (  11.94  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add interrupts to enable byte-cntr function for TMC ETR devices.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..0f2c4879b4f8 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -1771,6 +1771,9 @@ ctcu@4001000 {
 			clocks = <&aoss_qmp>;
 			clock-names = "apb";
 
+			interrupts = <GIC_SPI 270 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 262 IRQ_TYPE_EDGE_RISING>;
+
 			in-ports {
 				#address-cells = <1>;
 				#size-cells = <0>;

-- 
2.34.1


