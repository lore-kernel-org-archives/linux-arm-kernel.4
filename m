Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 193D4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 05:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e+nW5d18;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FCCgQizD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DjDPzjfs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LukJPJQRoaFBn/i7w1M+u/wz4UzLjb8Yt0FkGxXv4/s=; b=e+nW5d18629C+I/J4hSzJlX6QH
	3DkjxVEu3hoVJz5kjrsCyeoDRT7cGUoVl0iIs3JiIBvUTTC4ghSmfZ0kjBQpFwSXygeRTiQTdtWW9
	zjUPblSlWZ5dznc51YTjTdfXbL5HDah+zmvjtgIXgOdBaTUM1CvjZU5yM+rcQs0wzbSN63BVoBOdo
	i8QfhLozcpsowMdjXPSvBrD8+cuvz5E1y11QWVT2HlXTdY5XQun1qEgYq/NxO8GOZzVhTCFju9D+g
	y3oq+Z2DqaVE3fyKjSH1Zp4F5Q2+n31kS4887/1N1D8S/xfiIVAj7X3Wix9D68Z/09butX30j5QMH
	6mXBjCAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbWan-0000000DtMV-3bDn;
	Thu, 10 Dec 2026 05:21:21 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbWal-0000000DtM0-0Tgm
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 05:21:20 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA3HO1j008736
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 05:21:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=LukJPJQRoaFBn/i7w1M+u/wz4UzLjb8Yt0F
	kGxXv4/s=; b=FCCgQizD9zY7R5BUEgXQ6fk4XM8kaHduyR7vRS9bjGo7U7hsA9P
	BURI/JYoLXgBDnFOOUyWrtnnzReyGMQygl7hY+XnF16PNCBay787WnkbmQBw0CmH
	2TBBmRIYvpD+1mezJDtX7PpLCdHMvz9MO7SzeNoDsarRQBFXQZcv+fwm19P/eF3K
	lzNo4XzrP8msCrsfkyMzd45rV3++dzNS+YBAkGg+xSxPOx1kUVbNjcpVG0uqV2Qk
	tf383YWZ2gyCMsJIA4FV+XOShRAZEkrdkMyP/Rf0QgGN4I65FLbvkTK7HKG5OKb7
	gGzz+KTWTaRA0YySOZmt+aks2zJvdX+YJTQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg01y6t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 05:21:17 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so1112330a12.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 21:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796880076; x=1797484876; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LukJPJQRoaFBn/i7w1M+u/wz4UzLjb8Yt0FkGxXv4/s=;
        b=DjDPzjfs7SGWAT55XunwGC6xAnpvGOoyq3eXgnkmwvengU2urq6yHjxLxIcVxQKe+Q
         5mmUFIaNcZEr30TLI8smyj2jm0rqsjhDPhC6MQedgO3objcsSa1mMRw2mJTY2BmLFzA/
         619o420Sq32Y9SYG+DuAk1a5ZtoG5BsC57k4xQUl+63ktdQUL/QNbgFdRz3JyFFRb9He
         ePWRcCXGuy6hJa3sKXx8eVg9YWAoeOmVU4hUTUss4uWkpvqz4AZwW/FVLl87VeEaqaFn
         T3cGOeZPXY5qsULhh6Vssj9mTl564AgWBHtxv57pOsa0KTkF95Z8J5CraLxlhLYJ2dME
         f8Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880076; x=1797484876;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LukJPJQRoaFBn/i7w1M+u/wz4UzLjb8Yt0FkGxXv4/s=;
        b=ubrEemdF6iJJov9atQiPBRMhzPzEQ7inW+2SwaZqUomkqGzUtqgc3uIigMVzr/K08i
         zGvmP6mqooY0Aoau+D7s6uNETYj3zLRQPMs8wF7+fzbchEHtFWHGcTEprRf02kh9qODx
         rZ7hnjmulRCd2h/MhN25Q1C/PAs4nBQW0vinkJ5r4Vw0m26CMxGZAg73wOk2uHtn5Qtn
         wLFFtLBFqf4nvGLRrpoGWCbTeISq1zTra5+8PJBdGglSzLeUtuzPKhfdnHF4yCezYhvu
         ANrDpG0Y57T/r2sTMquctMJVUBSnE+lhTwqpULNw6DsCCsLfp2oHSxVcHDp0857FXH/l
         kIFQ==
X-Gm-Message-State: AB4q+uGt4nEv212oXV2vr1pNWiZaYG/sbJj6nA6ai815Wh2LYDOo3eb4
	ke5LQHN20H4Nq2Sy1FRA0UyHtwmHtNa/d1qu9PoX8hXBpwpE4kV+WiBR26zXm7R8Sfjynlhh33o
	JXb/p0UO3nVPgmDrzo8MHBdn6Jm72GZiUt+VxuI3MeE+faHYElXCWQ6WoOd2bfqKOzvXcfSBYQp
	/2EA==
X-Gm-Gg: AZFdTZfvyJrSXW49mquve1gbylHkibSbA57A4RYs3N6I33W1NpQPtEaAMGWpamVtxHH
	DLd9XsmQ3GrmwjY3iXbPO8e0Oz66wnk/QSsjK+fvyjNGjmc5h/BnM5zNxf2K7EAEwi+2x0AN2q8
	kY5TONbAzmf6uz2c2iz6G+i8gKtdukO4I2DrZ4kRGWxCb/eABEr3jBTYIpcYc7RtuK6EttX4GUh
	Q7yIzjBD0S8TdF4bmwYbPC/WocWm1p6c4cRh6fgj51T1n7BaYtuN1CoU+vwYzjnNC8z6rxWmd+Y
	VkP0vHZloX/Q9gi7yDPTauxOjXZx3X+yu1lo2vzGjxS5L/d9YPb1yrGF0g2WmAoiDuoP8GHP3c/
	ZvU0cLMW8SfLCfVL2bfDzgfa32dwWDPhvaiQz5zfQxR7Uoipn9lAsD+NTVltaGkw0MXxAv3kTla
	ZCju/3liuWiIpAiNDiXF9lkMoqy/oXz4oHYKKf8eEkRloVmTKiMXdLBWQGsrI=
X-Received: by 2002:a17:903:3bc8:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f42c58c837mr51485555ad.37.1796880076135;
        Wed, 09 Dec 2026 21:21:16 -0800 (PST)
X-Received: by 2002:a17:903:3bc8:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f42c58c837mr51485225ad.37.1796880075664;
        Wed, 09 Dec 2026 21:21:15 -0800 (PST)
Received: from hu-sawahn-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de24fsm30229985ad.51.2026.12.09.21.21.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:21:15 -0800 (PST)
From: Sawan H N <sawan.n@oss.qualcomm.com>
To: will@kernel.org, mark.rutland@arm.com, anshuman.khandual@arm.com,
        robh@kernel.org
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
        linux-kernel@vger.kernel.org, ganapatrao.kulkarni@oss.qualcomm.com,
        trilok.soni@oss.qualcomm.com, ashok.raj@oss.qualcomm.com,
        jonathan.cameron@oss.qualcomm.com,
        Sawan H N <sawan.n@oss.qualcomm.com>, stable@vger.kernel.org,
        Leo Yan <leo.yan@arm.com>
Subject: [PATCH v2] perf/arm_brbe: fix shift-out-of-bounds in brbinf_get_cycles()
Date: Thu, 10 Dec 2026 10:51:04 +0530
Message-Id: <20261210052104.4141021-1-sawan.n@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: IidR3ky_sLsu5sE5Aj_72AtWBNdeS8I8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfXwh/f6IP/oa94
 3pN011BFxUbUi1TriPUSATBpQVbhFqiZEYTha29RrQErTyZ+YSngMzDcxBIUWWx781vFMrzyWDK
 HKVW5mQF7IfjTPEF7NTFPoWX2a3QswVlZD0evMV5GYzkYlCTyDV8nGvWo3jRst+R/ipoYZWkjO5
 3DrkSrrA1nv+gdKa68ekBeg4GCe276WYxT7oVTirBcMAnlsWJ7Ovi3EBI0fVrYfgVj4gvYWtVHF
 2vi0gepDtWMwt569JDi39w65gLQv77SM12Bdu3gHJLqIs66j0DRERbv7EUsvjdEaoSmdcbUuvbQ
 2ehGFrO5UJVC6lwNIJ3PRZpTlT8u7EDE1E36cL/HTV/mHHgTlj0ls1slbSt8x9gHATh6PbLsP8b
 uoCMlKihKXJgy3KsSKNKq6BWybkQDy+HaSgeeOJYKLwlScQYPV4HUpSW9TpJ5BRsVAaycidjxty
 ypmqY+bRsI8MEyuLStw==
X-Proofpoint-ORIG-GUID: IidR3ky_sLsu5sE5Aj_72AtWBNdeS8I8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfXwtX/9WTswSxV
 BhcZ3hTwbGsF2cgtO8/65uAce8JWgHmCH93D13F+6K9DCgwVcOxeUP3PM7MXWf2wIFcKv+ZO8Qw
 ulV7b81lYX4OrKnvivRqu6TuRpvkLRU=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a36cd cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=b4QbMQgcCY26UlbiE5AA:9
 a=3WC7DwWrALyhR5TkjVHa:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100021
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_212119_273505_AF9CE806 
X-CRM114-Status: GOOD (  15.07  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

brbinf_get_cycles() computes (mant | 0x100) << (exp - 1) in a u32, but
CC_EXP is a 6-bit field, so the shift can reach 62. Shifting by 32 or
more is undefined: UBSAN reports it during "perf record -j any", and
in practice the shift count wraps, so exp == 33 yields a tiny cycle
count instead of a saturated one.

    UBSAN: shift-out-of-bounds in drivers/perf/arm_brbe.c:200:26
    shift exponent 62 is too large for 32-bit type 'unsigned int'

Since (mant | 0x100) is 9 bits, the result exceeds U16_MAX when
exp > 8. Return U16_MAX for that case before shifting, which bounds
the shift to 7 on the remaining path. The min() clamp is then
redundant and is dropped. Decoding for exp < 9 is unchanged.

Fixes: 58074a0fce66 ("perf: arm_pmuv3: Add support for the Branch Record Buffer Extension (BRBE)")
Cc: stable@vger.kernel.org # 6.17+
Signed-off-by: Sawan H N <sawan.n@oss.qualcomm.com>
Reviewed-by: Ashok Raj <ashok.raj@oss.qualcomm.com>
Reviewed-by: Leo Yan <leo.yan@arm.com>
---
 drivers/perf/arm_brbe.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/arm_brbe.c b/drivers/perf/arm_brbe.c
index 073d14584741..2ee0d8e0c532 100644
--- a/drivers/perf/arm_brbe.c
+++ b/drivers/perf/arm_brbe.c
@@ -187,9 +187,16 @@ static u16 brbinf_get_cycles(u64 brbinf)
 	if (!exp)
 		return mant;
 
+	/*
+	 * Bit layout: [ 1 : M (8 bits) : (exp - 1) zero bits ].
+	 * It takes exp + 8 bits, so exp > 8 exceeds U16_MAX.
+	 */
+	if (exp > 8)
+		return U16_MAX;
+
 	cycles = (mant | 0x100) << (exp - 1);
 
-	return min(cycles, U16_MAX);
+	return cycles;
 }
 
 static int brbinf_get_type(u64 brbinf)
-- 
2.34.1


