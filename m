Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8CC606A693
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YFaFsxRm;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7lwKua8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aq4RC13B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=; b=YFaFsxRm1ukcUx
	Cj4aDoVfXm6Y2RbwPHJANJcx7T4iPjP6y7nj3UcUACGfqKkTSbqsM/G3VGak0nM3kG43nKFFa2OJ5
	X5aTcICr+VTYnVNYKJ09Pba1qiS/RpopuvbEOBeVRHOjae0yWL/of3AWEI9WBHLrDQhqPVgZPGprS
	QfvoD1EqzduYz7l9t1Tpsceeg+4bEUVMcir3rWBkfwcJv4a0gd0s55mrCiMksW6QfJi3b9vHDBKn3
	466RpYy7vn6eeaRN8n2JFFgDpKgrVRZIdbYREhpmzbFJpsGBdnF5ZEMACaqeuF58e5Uql255OZeCC
	g5ns3weGAIt5nMRC1eRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Zl-00000007A75-2x9a;
	Mon, 14 Dec 2026 10:46:37 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Zi-00000007A4C-2PTE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:46:36 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh7cc4154843
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:46:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=; b=p7lwKua813riHCkj
	gkY8HgWOgFZNcIcXnCwpM8sh6dxDl8nIj5TEaAVciyVXU8tRfBZCnCaOuVvTq80q
	9luIZEx+2W0BMLfXKoMX7zRGiPhNHDOh0KLJ/nMH2IF+kCOcCRSrba4OqONHRsIM
	EvizXP25Hl4igOCBysys+oiG985f8HTx6lDDy0SU1UU7yDm27bM1K5zETvMRbHpL
	bQ6Rjt4CeGd1x4MfZdJaSvyNZUV3nSy0IBojuPfC5AnF4gefNViB+zAkaSERUP4n
	TIcUgFdbAOwBG8ZLV6HBMXwdcrBE9bZWMzZ+pXUagA0ENkSG6RAs297o3F5+QDJZ
	QHzqFA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2gesx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:46:34 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1a8390db8so1088196a12.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 02:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245193; x=1797849993; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=Aq4RC13BrmKydBXUKVhJb/yHBqRjGK3UJOjaWNNnEOXAUC1x8jod0CtQKVMNYXzlUy
         UEMDLct7w5Dsf5L1vSBCbwlmgVfDrwmsbbkuTZKTdMIefVqzehi2HNK+TwEFksY4Mo7m
         MaoCUE/dKgNizILhTVV0Hl+wm4ljOLu+hNEO17UKDVAlmGC4e7xnIQVPQA1wGnzojRMX
         NKcnxIiWxlZQR+4B2i8P9X9IZc/y11JYE3fKqVbJgzCfvAAKYlLo9eYnCNCcCN1QxuLv
         HWrhDbszx/gMQCZwJI/OfB95vmob/ksuexfw4Wul4u3NNXaK56UXq9H0wl/krJTB8jBB
         Z3Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245193; x=1797849993;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=gITleSeaiN8CPaQSNcTZ5zT+0WUy1MhCOnmtt4Su47OqZWH8SYq6wsDpJL9IsCH265
         cGAfRWTkm/or60ETz7zdjVuJXvf5m1pDYeDzghBdX7yYg0MW0mDBe+XRxms47lyAd6rV
         XCX89VBsc7QstA59wsnP27qaGNzAEwmzRlb6tPvFZiPAMaxEOZZKbebivCdgFs/UNxew
         dyy5FnI6fl00fx2nGtU+j/50cAGXU1TZWLf/eWC5wVYi+G+LSQzfk2FcXar8QNVUNO10
         S++WUcRylNziUTXuBe4ypb/TsVAf8aNqVW7CvS/v9+x8pYCDTJiQifCHhFs98+j7SA9u
         wAXA==
X-Forwarded-Encrypted: i=1; AL+hErGo600mXNLT2GX0F1uV5YsSTZK9nbDcLt8MCMEgk+PP30CDZPKmg8e4qyaXFMLK+nn+EDfxBQ5TneKM7nhsAa+h@lists.infradead.org
X-Gm-Message-State: APuU4Z/B6gabGc0FKT+3kVNKU4KXyvzmchonXa9Fdh8gp652Pp271pgN
	IzXqLj9x8M3KRBxedikpyV1VF5s5HnNAX0zjB03XfE0slCBroAVweaP526vbrKtklFUcJMYq3AG
	nyGHvPF8e7U9sjO4SfJa+x5XkrHcmkMcOb2J9DEJgzdR8O2reuPzYa2y5OJLVbuwj+lHFckXMhU
	e9RA==
X-Gm-Gg: AZFdTZfvfRln+9MUOnB+NHXRUGShc8FxxDJzGlMkBpe3Tk/IXTUj1yd1/pqYueiWLL3
	Ms5kxQ34gomgsPvFs/jHBNAu/H2jQh06kW6zbw0RDHqVNQwt+fJZNhfiJTpu6eOgNGAZLaa/lGa
	1XpjLYTpE8rjv+wiGmvTojSCKpOWWWBl4RsO4+ku/JjL0HiP3UUmYCi4gl90mjhMywtQn+i/wT+
	wsRTNKxv30jh3yhIWhskDKthIyJBVNLI9ZMR4cFKy1otwUqm3fpB11/dGfsGe63I0A0h8SMu/9K
	geIbaAVIJkLq+6WXgwOhMBJu9LTh4DjchL5zZ2hvjMwxxGZXHraexCwE3OFGVscS2lcycfFB7aM
	apu9VGUSqGudujs4pR1ynDmwswxBHDcvpSEG8AxXGk3//XdJWjldC3da3B62ZYFLzW2Ics8BIMA
	o7gOmr7oVy9AytxuJXq/4xsy74nG/fhdx2uFFdX+OfB8cMyiAIJQ==
X-Received: by 2002:a05:6a20:431e:b0:424:fe1e:ecfe with SMTP id adf61e73a8af0-424fe1ef1f9mr1780221637.13.1797245193536;
        Mon, 14 Dec 2026 02:46:33 -0800 (PST)
X-Received: by 2002:a05:6a20:431e:b0:424:fe1e:ecfe with SMTP id adf61e73a8af0-424fe1ef1f9mr1780184637.13.1797245193029;
        Mon, 14 Dec 2026 02:46:33 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd84fsm3237735a12.7.2026.12.14.02.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:46:32 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:45:34 +0800
Subject: [PATCH v25 8/8] arm64: dts: qcom: lemans: add interrupts to CTCU
 device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-enable-byte-cntr-for-ctcu-v25-8-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245141; l=769;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=H7DVeAEbHtXjXTSFqCLHvC7U2tJyZH+fovXbYP6ztKU=;
 b=ZrHIEI5uX0gmNd/NKsNOtqMYX7yUzsosqAt7WjxZZbpcxKICQfW9zvlxNbGvcST2ZPGi19Clz
 Yb68M+pFmw8Ce7LjZjEvJfMKzKypUYoq4Nsi6ZKK/AsCUz2QZRLqKTx
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fc90a cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=gBkj9RZkAcI1HbXH1KoA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: NQSR1z98bLa9bOKz99zESandvd2NbQMY
X-Proofpoint-GUID: NQSR1z98bLa9bOKz99zESandvd2NbQMY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfXwEFg4W48P9Be
 C6Zd/SFRSP++QJ5K7aVhK3CSPECt+AOt8SVGpbvHMHyR/uRVjv+CLhlRpTDJqJS7U8CEpI3EDzI
 FM8dqerxKNIQtvxoZ2XS1RZjgt2UcK9iKyNN4Whck4i6BQBnRDQ341Q2Q96ITOyGE/NxIgSmB5Z
 GbGVzUhPSEnWl1CUuKwPW8HK9Nwf4W9WvrxfvT68qe0m5VPlmWGJWXCFdLccEP9kVWY2UseDmPW
 bphLOwgpc9qzQNDXXtRH9kqB1ZMcg4+UtAWpC7rbRSRvO5mHQTSOHVJVe4bIne02w11MDIh83Fe
 3t9wkL3BiRNpIPViRqHlSDHB5A2Ug6p0nRS2mB+qOgR0tPjL328+enTOsnx6CdbN5MNiThiNjYn
 Lz7x5qifKcrtnU4YQL4bvMrR4RmUjnhF4ZQoJvDvGeUIB47NWjQil/o6TqSPVxhyKpPTdekEyNx
 2zyF97ajwQMPuxRUKOw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX3vXILGtz9nXG
 5HBgd0bo+ZFsx4y+zeTqpMeq1e/xPleJZn7Qk7pRUvKi4AA29lWaE8D+SLe5bW7uIUZ5u1tcYlm
 io2fdpzIYnyJqP7RxvqH4xCf04HNH/s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_024634_632592_FCF7E2C5 
X-CRM114-Status: GOOD (  11.67  )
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


