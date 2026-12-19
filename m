Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FBC606A339
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CV3Wv7ma;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kziA6Wwb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OvnH7c48
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6AcUOs6gd5lR5rQSOqRGq8Md10wWcZMFrsKdZ4T+/oQ=; b=CV3Wv7maHEH+j/
	+Me+1JP/518rYKNJkUjNzEY+7TqRP5CLql/8uDk4awM2Sz32ecII66YaKOofNSRiKNSczTc8d53gN
	yHFEbbWyDK4imZlhwp5RZJJYeWEmLf3aMynqPOZ6teIO4h3h20VjZT891Xr/ZqNDm8HD/sgA6nBzS
	1XGmeoJ+fZSS3VBPGIOOzJXM48Dav9jGx1lCURm88D5in5ohhhATgK4CwNaMUU4GTsRGnrWfuxO8Y
	22V2B4cTjV67pzbxFsjpAdTM3BWa+zSTvsV1XEFDGz+WNDTQhSC+OxVtbgyy6VLXX0oJ/zsZNRWSr
	ghDcz77IjLXyem72xsjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesxF-00000004jqb-2GOD;
	Sat, 19 Dec 2026 11:50:25 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeswW-00000004jST-19BH
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:49:42 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uB5J3005434
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6AcUOs6gd5lR5rQSOqRGq8Md10wWcZMFrsKdZ4T+/oQ=; b=kziA6Wwbhw4UXh9z
	n2NCvpzr+pVsOaUkda3n4gSxODGNG9pBnUsQXyFpxpGKShVIPr3x/27KxadkVl0B
	EQODYNwKTtBFwaJy94QAD41QwnZHNT0NCnH7rZIulsGvi+57vrghvcREoiDe2RM2
	xpOgkAG6JGYP9W7d5nZThrJ0xd0l4ilrmQaEDy1Ue1MEA2LCPPePC3bUNWb7eN1l
	dnqdkQfFtqI/Eo+UNPNn3xNPGQipoZSPsJdaqDSbFuY33fyOEwp23G38VLVBOYGM
	hrGanU8OLdefh0oeh8xYO2b99qEsiDZUO6ZuZtXrQT7Cw9YtyhE72wCmQ+7gkemi
	XmvcgQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rm55-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:39 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so516357085a.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 03:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680979; x=1798285779; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6AcUOs6gd5lR5rQSOqRGq8Md10wWcZMFrsKdZ4T+/oQ=;
        b=OvnH7c48YehgTnUxrJf4zODoz7+0x27soDnkzcnW9ppW76nU+8JhN3MxQgviEDCcQ8
         iuvlZZFW1i6mgG5XdhTLgiYVDS9JrzchxrZGtHtIWv9khtxJ85OdyYlqQduOS/dgtFA7
         sZ/q1OKzyNzG7U2vVEvI+NDFplQWqc/82G6MTdTLlCIOLUgnjKn7pBX3uX01V1O3hEEI
         iWwF13uQctIKuhVgeC2vvmILIW7CzCSs57q2jDqXlExjYG028NL2WYDqjWWxlGFRXkMP
         Hk7J6bi9pkp8appwFYYa45q8bLQnB1lvuYjHW9EdbmYGW+q+p55FBQtnDKSURecuKQaC
         fWJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680979; x=1798285779;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6AcUOs6gd5lR5rQSOqRGq8Md10wWcZMFrsKdZ4T+/oQ=;
        b=rN1dEydKekTNJ/7SZEVV7VyDsE7mA9hxkjNuXWQgxGa1tos4B2tht8g/NZlMhB2KXR
         28MoT7EnAo//q7YByLPfl+UMFrqLBPw+NG/bB0IfVF6OmBJc6LJnv4pOnuKG0B4GLBhF
         stmiZiJY8VtxcoHEfUjg8f9YJZ5se/o5netHRiB6HjnFdFsB+CyOvvQr71eSI5NUrp7P
         TqRMM+JZf77DKvjwOwzhUb34nIsmoBer7DEMpaZpvM7Ckf2qd6+y5ZAI3og3GH0tq2zc
         RVuO/jylhr/spzWeHSQl0MakFi//zTqr1ZCu8cHY/PkT7mlBV99elFXds+H2/edLZShJ
         QCLw==
X-Forwarded-Encrypted: i=1; AL+hErHf1GKIhq0Rqo6zyzFriUnKgeebVQ9y49FXgp7IkIckw3EP2tXqET3qH1zqLGacI0lGXd6M5RGJgV5QSWX/rFdU@lists.infradead.org
X-Gm-Message-State: AB4q+uH8wTDmniMPr4SNgKRPr8LKQIrl1jGYLd7MIUtEHxp7VwdFBlrw
	jskzjdv7n5wupRDzJtXz3v/SR+0tfZ6MbIS8wcv6z27Y0vk70pW3JwJD2fdrWA3Y/zP1DiTAMCO
	Sfcabd+R6l36PAbszaJXI2Vgc0ukx/sS5V3km0ljv71LLGiPoX51nuFnxUbnhY5oG98sccqAgdf
	OqYQ==
X-Gm-Gg: AZFdTZddbcaumBCM7m2zSsIcUoXvAcYrSVSt5vjQ6KfyK2rcjpI8hSlKJ+rpHT3jGXy
	fRD1KF1wR1cQsLyRYObOEgl6Fdzj/3rTb6STs+/IiIYRou/qccbe8H7m1vW7fOxvh3eXUFynkD4
	R/M32ESLd7LXX+9XL66ftTLYnIoYvvRc1O6xYU0UlSFxaSEzzzveMvjUp9s1fTgrLySsQdZ8UmV
	tB9anM3Y4CTZgYy941GJRwkESwWjjj/yiRxQfvdJIZcfIR6DjTbYnlGosMjHAmICTCd+PMrblGQ
	MEJ8PRJiwX3LXtwphwINQ5JLH8ikG0Sk/kwvYsAD8vD0QTsNX0dUF+ljw40cSWY9sPmKfH+hsPc
	nW51ERT3prBlngkMrYuE7b7FjXA0fOfKyVC9B8pRqLEprKEiGOhE9SjaVm6ht/pC6Grwjk/0iQu
	kEo+DE0zHRNqK+zY6WDKC8sLUM/AlV5RVeoZUA6/b9WK+rSHEdW7S252wg10iodB0f6XCWyrbO
X-Received: by 2002:a05:620a:4002:b0:939:fde0:a71b with SMTP id af79cd13be357-951d779bdf3mr271551885a.0.1797680978754;
        Sat, 19 Dec 2026 03:49:38 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:939:fde0:a71b with SMTP id af79cd13be357-951d779bdf3mr271548885a.0.1797680978294;
        Sat, 19 Dec 2026 03:49:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:49:01 +0200
Subject: [PATCH v2 14/18] iommu/qcom: program BFP (prefetch) settings
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-14-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2362;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GBgTdSba1+Ma1fwLHoykLKG4WC+jlDGEa82OK2sjHXM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8ufW4Oc3QOgqb6f1FgTPqdcxKfG3uwJKopH
 llnd7KC4caJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLgAKCRCLPIo+Aiko
 1QG1B/41RkEieUQkwkO92wWeA/TaA6hYIpr2EbaF7W2aPWdbjn6sZWZkdCIYvwy6xfrhmyDCUyL
 EHERZ1vBvjC2v5xKu/rvWS/A7JjyhKXiPyEmUBnIo2Jmb8QcICTsDB/Ef/jRQ/W7cB75OJAotwa
 zU6AtN4c4dYWiF9O+jLPPEqu8kE/C3v+2xjOPOinT9eXEzpDie9Naa6eqFoS+yhCl1gr9kFwNGR
 5OL78DvlJ8N/xsGqwxE4/+33nxcfQVjHR7oa/tZLoakigqXV5uSQxBJ9r4St1F8bd/bSxQ0oERN
 a4CdlUkITamSbNhRaZg9zWD4BrKF7fLyps2qYylp5P4x+5Wy
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXx4zIH89AYShz
 TTso18PDFbr0yL7UZeCAvK7jjbKVfI9B8G+HLxnlKfJGB0ilPiVOdvrc4USvH9Hm9i8zo5X3ayn
 utnAPJLeD2VmH0Oip96WAs+UzKu2UVQ=
X-Proofpoint-GUID: FS_1mVzJy7Uyp8I_BHfZJk5DkmaHKrOZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX7an+xlQkEsdJ
 OkyPPnUkOs92vtfrKHG/ai/YCmJRFQ2oQ/+rUOLDZuWkvv4Lj/Vex4T6TWIZtOtRDMKfaAuD6m5
 wL+UrLJsyK+w7v6pdpvhvqvkdaMJCJEtrgSgokt20Zu1rMHthslqn2ApkxR7B7Mu6DI0kSqjFl7
 DSyZwDnk5h1HcHBcXTtiXgSb/g9oCKKF0dkXcgR/oIZXTwBWs2lgly8MkwoZM/cG4itPCdXteBp
 sESJj/WV01pOEtc6zvWDFA4sC6NDYpGVrWqmv9h2T0hm73hbBZ2QhliLauS4MTJfRXVDBXZxoR7
 VZz1HXv0eHUq9y/xt6HB0JIiQ6YCVPWyDP3YMrNtg8mdUkK+bw5xJnhQ6KoiUiCf+ENTi/el+Dl
 iPzDw+aKTPnv8CRC9cVpVb+6tnPBEez6WxKP5KLp5u53r4sO1kbMQ3SjYgi/ve8QbgVv6MuE1TR
 F0DxPeRuUQkcJ7UokPA==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b266f53 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=kMVu1NuzAXraACmdzHoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: FS_1mVzJy7Uyp8I_BHfZJk5DkmaHKrOZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_034941_445515_96A2791B 
X-CRM114-Status: GOOD (  17.93  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MSM8974 QSMMU instances require additional programming of the prefetch
settings in the instance-specific space, with the tables being specific
to a particular instance (rather than the SoC). Implement support for
programming BFB tables.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 5000899053d3..640e8d4e3952 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -52,6 +52,11 @@ enum qcom_iommu_clk {
 
 struct qcom_iommu_ctx;
 
+struct qcom_iommu_bfb_reg {
+	u32			 offset;
+	u32			 value;
+};
+
 /* Per-instance configuration, absent on msm8916-style instances */
 struct qcom_iommu_cfg {
 	enum io_pgtable_fmt		 fmt;
@@ -63,6 +68,8 @@ struct qcom_iommu_cfg {
 	bool				 halt;
 	/* faulting transactions must terminate rather than stall */
 	bool				 no_stall;
+	const struct qcom_iommu_bfb_reg	*bfb;
+	unsigned int			 num_bfb;
 };
 
 struct qcom_iommu_dev {
@@ -263,6 +270,25 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return ret;
 }
 
+static void qcom_iommu_bfb_setup(struct qcom_iommu_dev *qcom_iommu)
+{
+	const struct qcom_iommu_cfg *cfg = qcom_iommu->cfg;
+	unsigned int i;
+
+	if (!cfg)
+		return;
+
+	/* The BFB registers sit in the implementation-defined space */
+	for (i = 0; i < cfg->num_bfb; i++) {
+		if (WARN_ON_ONCE(cfg->bfb[i].offset >= SZ_4K))
+			continue;
+
+		writel_relaxed(cfg->bfb[i].value,
+			       qcom_iommu->global_base + QCOM_IOMMU_IMPL_DEF +
+			       cfg->bfb[i].offset);
+	}
+}
+
 /*
  * Halting the micro-MMU quiesces the translation front-end: it stops new
  * client transactions being accepted and waits for the outstanding ones to
@@ -1071,6 +1097,8 @@ static int __maybe_unused qcom_iommu_resume(struct device *dev)
 		}
 	}
 
+	qcom_iommu_bfb_setup(qcom_iommu);
+
 	if (qcom_iommu->cfg && qcom_iommu->cfg->ctx_restore) {
 		/* Restore context banks lost over power collapse */
 		for (i = 0; i <= qcom_iommu->max_asid; i++) {

-- 
2.47.3


