Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E71606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MerxyEuL;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sx5ZxYZJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jOQBy0KR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=shhwAvbgCFQdwSbnM23hmKr+ZZpc5vlHzfrZ7JqrW4g=; b=MerxyEuLq7Fq5Y
	d9Gcrx57YL+VjTtf2wXZSWbd6BrulUn3lp9H/wC+UyLlUv0G8PKHr3hsejxI+6+c1RnGcRIufl+WN
	CK3150SgygeXalR3lnwDuFe6D4Y8IHjn/UE/F4fTM8MQP5NlnPRTqF4YozQC1IuH0gbvj5a5z5Tln
	BL5rz36eDSz0+L/txcTqI7xE7nLpQxJAn6l6Lzdlqb2WXvpNhDqw43vMY0S08rQoJc5jsXhPNFEXM
	jJx3dwgBWFSg5Q3FQeYdFNXcuW+/jcgXS13BmJGAFgvKDFxrvZeUnGDX5p91aGNB05FdC6JMtcVfe
	ZybwaSr9wJWuWQD8koog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCce-0000000H5cG-0vS3;
	Thu, 17 Dec 2026 14:38:20 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCcV-0000000H5Yx-0ka5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:38:12 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQZvM4090545
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:38:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=shhwAvbgCFQ
	dwSbnM23hmKr+ZZpc5vlHzfrZ7JqrW4g=; b=Sx5ZxYZJYV/aVQjxFXeerendlKg
	Gxxe4ocRN+Y2QYS9JZW5Kc6RT0ijQsqaBUk9n92Prm+PBPh2ATqxH1nrNxaw8I0q
	HGrw+s0mtS8n2ZZdOo3COu+VVUX8oIfJ4kRcxOSB55He4CZdZggZRDvzfOzS6cW6
	MZTZKTKSkI9vgj95toPbNK5gfmb14QaudAw8LE2ED/Qtti6E+Kpd13crF7e7/2MT
	6ihZZ+DM+RdIcWiXpnhaMP6dm3AJFTRIOouLYCNZhY893TK+6kJ/54DO+LRrGItD
	batwCvLF6y9bf9eIog7OaihNGnWmTe20EA5EJOvg09BILdis3nIqux8nh2w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce945w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:38:10 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so958857eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797518289; x=1798123089; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=shhwAvbgCFQdwSbnM23hmKr+ZZpc5vlHzfrZ7JqrW4g=;
        b=jOQBy0KRpixKP3kaHbKXDD4O0Mlg7EKJcnS5RTuHA/8Ownrowl+zsTpZD8n/83j+y2
         7stxBuWLDs70g3JKcS6uC2GqIbgx5RLzmF8w9V2bRYjDvgSvsjgaKrubozgnoQWdolJQ
         b44cSA3JqMtl9joDvNliH7F1WTkKa/S0sUpianhrzh05tVkSiZmyVidWGg2NjWShd1sk
         rc4S+XTYN/Cam008jWy28XRyy6mAxeSOSbYRlsTM7iV3MyaCmMbN9i0Q2Oh0IFNa/dNY
         hz+YKTN6MBubJSey2NX59Hn0c+wMB9Ua0/YfCBT2EApo37m/0xURm2xMYUJwSbrVBOb2
         T48w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518289; x=1798123089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=shhwAvbgCFQdwSbnM23hmKr+ZZpc5vlHzfrZ7JqrW4g=;
        b=b1RpxdYcqyHTJ+RP++i3oFHkdYksFz1AKvl5Rwmm/rw/15fNYlsLo+AZB/8Ol6/gbu
         WrVwff+t0IGI0cX3jf94IFKDqyB9s36no2fD3BjTW3pGVRf4kHT33xi8gylPqf4Gy3Ql
         PRllusS2hvMTcx3/Z8a8G8roLmM1r0WcbZLqnO+n6cvzXy/MfH1SoawRf6tIe7nYdy66
         r4NZQQWQlE1v3vD/AcN84tCbsrm1iphuIWehdf2+13qVPVPzeJwO3yTfxS6I7M8z/2jz
         oxDU/s4trfsn9QS78abW/hgphTNzz86X6OuS9tZWpINpJA8f162ZRmn1WeTyjhiVTKqh
         Wwqw==
X-Forwarded-Encrypted: i=1; AL+hErEHTrkoXYgEShQZ7XJBMGUj/8qsiYuIGoz2vkNRdSDDu3Od8vH/wIznIaeXNO3WYVFOrmIgZm0MmUFiorUUNVN9@lists.infradead.org
X-Gm-Message-State: AB4q+uHU6jgecS3wVSnMAEAxzQhD/pGuAJsIhUsJwS7GcfwDAhsKEwPW
	mdmabhWyQ1OtH/8Z9tY9YxlMnUIltiKYwMqDEFh6Jwa0jNhLqcodnPohmG8/QVrcCmQhMbrb/MH
	3ZPUrRdlrGcJYd06G7LEeCxOIhLjCzyYhhETymDxghewNEd9nd+Cs7QnUdkci9xSw80sjDpJc8T
	PIQw==
X-Gm-Gg: AZFdTZcca+0wFS9x/KdIG5fbT/cY+09930AcTvzDm2EXLvV2UZwSWQsuLxmDt2XiZIZ
	wnQSBc0/vQw/UvmHJpMmgb30WJEa/ZmHDZOfW1EMRcmRVjXJUl6dJYqNjAbn/3iIR6Mlfcjx3QK
	GM52xqenRo+e91I5BCbVD89mxFfh5BkZuWhzIXrBiobyxnC2gYspLl3vjFiqHyvgCj+hc7iijbg
	Ac4ZsMQse5jvVGCBuMfACZn8pkWYTePcchXA5R0dbyiiaG0j4Oq+A2TLL+7xhvn/Cjvs9KkpSgQ
	Hy5mwX334B9xEHt+8DvCe9ugH/SDLWYDHAwQmxKPK4+9MYobgmw3JePlkZeAK6z37e293WqyMw5
	EGbhBcRwfU+no4Jh22mkqK42cVZU+bPP0emkIIIFFkcIUYYrWjYsLMx/bMzG+6Me9C1lN2S3+Qy
	axm5+19iuvyJMXTvJYBoQXpnbosdUMRdbzg3o=
X-Received: by 2002:a05:7300:df02:b0:38a:500b:e0a7 with SMTP id 5a478bee46e88-38a72585177mr2767752eec.9.1797518289029;
        Thu, 17 Dec 2026 06:38:09 -0800 (PST)
X-Received: by 2002:a05:7300:df02:b0:38a:500b:e0a7 with SMTP id 5a478bee46e88-38a72585177mr2767703eec.9.1797518288454;
        Thu, 17 Dec 2026 06:38:08 -0800 (PST)
Received: from hu-jinlmao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841be541sm18094635c88.10.2026.12.17.06.38.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:38:07 -0800 (PST)
From: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Cc: Yingchao Deng <yingchao.deng@oss.qualcomm.com>,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        jinlong.mao@oss.qualcomm.com
Subject: [PATCH v11 2/5] coresight: cti: use __reg_addr() helper for register access
Date: Thu, 17 Dec 2026 06:37:54 -0800
Message-Id: <20261217143757.1367045-3-jinlong.mao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
References: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23f3d2 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=UX3y_Rvlo2B9FjUQL3IA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: XT0ifnrW3fzTXoOn_2QX6scn6bV5wfKX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfX/4jJbKeExjYW
 ozIwHgED7k9OlAdT4bdDPykgn7uOqTCaxqTl6FcxOKMCZU/Dk0r/8J2XXXu0DFgIE/iwZMFSwCv
 /gVN9sYyHt3sZa4g5wELdtcw0TSD4XY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfXyC1+PqfIJc+d
 EKkfDPqs2968vAhPS+S8Ox+k4BknJ+3hwd1UkY+h250+9zg46yiuVmtJx395UzAQej5bkW3aP3S
 T2LO75IqQKRQdkQkydpYG0FYf06+LXA/d0nla4pBVc/CqyR9P6cm4hZkdlkqVRO9BlisMbVYIZx
 pp0gcmbHWMhpgzAlTJ67GTOBrsO7zaLG8eBpzu2iNzWQ7hKGvhDhOC5sNgojpB6dObdHb3/L0Av
 LD6XOqdGS29DLAlkf9apUGrd8QB5gBV1YE9x9jhXM8ahIVVpzxJBRWhVrBHVKuDLqdSPF71/nWB
 h0emAYbYxMG1frLLocfop3kbzwIO9qAIJztTOegMgSK1YHIduNjOG/rPtqpYD+53/L4D21IPLTX
 Om3aGwTETXsuG/hfjtL0UxJvJbDeg5YesSlDvIxwQ9cVU91gaZ4P/pbRb3sRPIzwsWlzI2wOchH
 /QMBfoWLWfyPWSc9txg==
X-Proofpoint-GUID: XT0ifnrW3fzTXoOn_2QX6scn6bV5wfKX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1011 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_063811_336353_64BAC5E3 
X-CRM114-Status: GOOD (  18.98  )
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

From: Yingchao Deng <yingchao.deng@oss.qualcomm.com>

Introduce a static inline __reg_addr(drvdata, off, index) helper in
coresight-cti.h to compute MMIO addresses from a base offset and a
per-trigger index, replacing the function-like CTIINEN(n)/CTIOUTEN(n)
macros with base offsets and explicit index arithmetic. Add reg_addr
and reg_index_addr convenience macros for zero-index and indexed
access respectively.

Convert cti_read_single_reg() and cti_write_single_reg() to static
inline wrappers in coresight-cti.h, and add indexed variants
cti_read_single_reg_index() / cti_write_single_reg_index() for
callers that need explicit bank selection.  Extend cs_off_attribute
with a u32 index field and update coresight_cti_reg_show/store to
use the attribute's index field directly.

Co-developed-by: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
Signed-off-by: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
Signed-off-by: Yingchao Deng <yingchao.deng@oss.qualcomm.com>
---
 .../hwtracing/coresight/coresight-cti-core.c  | 36 ++++-----------
 .../hwtracing/coresight/coresight-cti-sysfs.c | 17 ++++---
 drivers/hwtracing/coresight/coresight-cti.h   | 46 +++++++++++++++++--
 drivers/hwtracing/coresight/coresight-priv.h  |  4 +-
 4 files changed, 64 insertions(+), 39 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-cti-core.c b/drivers/hwtracing/coresight/coresight-cti-core.c
index dba7cf3adcb5..d0e5545aad7f 100644
--- a/drivers/hwtracing/coresight/coresight-cti-core.c
+++ b/drivers/hwtracing/coresight/coresight-cti-core.c
@@ -55,16 +55,17 @@ void cti_write_all_hw_regs(struct cti_drvdata *drvdata)
 
 	/* write the CTI trigger registers */
 	for (i = 0; i < config->nr_trig_max; i++) {
-		writel_relaxed(config->ctiinen[i], drvdata->base + CTIINEN(i));
+		writel_relaxed(config->ctiinen[i],
+			       reg_index_addr(drvdata, CTIINEN, i));
 		writel_relaxed(config->ctiouten[i],
-			       drvdata->base + CTIOUTEN(i));
+			       reg_index_addr(drvdata, CTIOUTEN, i));
 	}
 
 	/* other regs */
-	writel_relaxed(config->ctigate, drvdata->base + CTIGATE);
+	writel_relaxed(config->ctigate, reg_addr(drvdata, CTIGATE));
 	if (config->asicctl_impl)
-		writel_relaxed(config->asicctl, drvdata->base + ASICCTL);
-	writel_relaxed(config->ctiappset, drvdata->base + CTIAPPSET);
+		writel_relaxed(config->asicctl, reg_addr(drvdata, ASICCTL));
+	writel_relaxed(config->ctiappset, reg_addr(drvdata, CTIAPPSET));
 
 	/* re-enable CTI */
 	writel_relaxed(1, drvdata->base + CTICONTROL);
@@ -122,24 +123,6 @@ static int cti_disable_hw(struct cti_drvdata *drvdata)
 	return 0;
 }
 
-u32 cti_read_single_reg(struct cti_drvdata *drvdata, int offset)
-{
-	int val;
-
-	CS_UNLOCK(drvdata->base);
-	val = readl_relaxed(drvdata->base + offset);
-	CS_LOCK(drvdata->base);
-
-	return val;
-}
-
-void cti_write_single_reg(struct cti_drvdata *drvdata, int offset, u32 value)
-{
-	CS_UNLOCK(drvdata->base);
-	writel_relaxed(value, drvdata->base + offset);
-	CS_LOCK(drvdata->base);
-}
-
 void cti_write_intack(struct device *dev, u32 ackval)
 {
 	struct cti_drvdata *drvdata = dev_get_drvdata(dev->parent);
@@ -333,7 +316,7 @@ int cti_channel_trig_op(struct device *dev, enum cti_chan_op op,
 	struct cti_config *config = &drvdata->config;
 	u32 chan_bitmask;
 	u32 reg_value;
-	int reg_offset;
+	u32 reg_offset;
 
 	/* ensure indexes in range */
 	if ((channel_idx >= config->nr_ctm_channels) ||
@@ -355,8 +338,7 @@ int cti_channel_trig_op(struct device *dev, enum cti_chan_op op,
 
 	/* update the local register values */
 	chan_bitmask = BIT(channel_idx);
-	reg_offset = (direction == CTI_TRIG_IN ? CTIINEN(trigger_idx) :
-		      CTIOUTEN(trigger_idx));
+	reg_offset = (direction == CTI_TRIG_IN ? CTIINEN : CTIOUTEN);
 
 	guard(raw_spinlock_irqsave)(&drvdata->spinlock);
 
@@ -376,7 +358,7 @@ int cti_channel_trig_op(struct device *dev, enum cti_chan_op op,
 
 	/* write through if enabled */
 	if (cti_is_active(config))
-		cti_write_single_reg(drvdata, reg_offset, reg_value);
+		cti_write_single_reg_index(drvdata, reg_offset, trigger_idx, reg_value);
 
 	return 0;
 }
diff --git a/drivers/hwtracing/coresight/coresight-cti-sysfs.c b/drivers/hwtracing/coresight/coresight-cti-sysfs.c
index 2dacca5c094c..8616c200dce0 100644
--- a/drivers/hwtracing/coresight/coresight-cti-sysfs.c
+++ b/drivers/hwtracing/coresight/coresight-cti-sysfs.c
@@ -171,7 +171,7 @@ static ssize_t coresight_cti_reg_show(struct device *dev,
 	pm_runtime_get_sync(dev->parent);
 
 	scoped_guard(raw_spinlock_irqsave, &drvdata->spinlock)
-		val = cti_read_single_reg(drvdata, cti_attr->off);
+		val = cti_read_single_reg_index(drvdata, cti_attr->off, cti_attr->index);
 
 	pm_runtime_put_sync(dev->parent);
 	return sysfs_emit(buf, "0x%x\n", val);
@@ -192,7 +192,7 @@ static __maybe_unused ssize_t coresight_cti_reg_store(struct device *dev,
 	pm_runtime_get_sync(dev->parent);
 
 	scoped_guard(raw_spinlock_irqsave, &drvdata->spinlock)
-		cti_write_single_reg(drvdata, cti_attr->off, val);
+		cti_write_single_reg_index(drvdata, cti_attr->off, cti_attr->index, val);
 
 	pm_runtime_put_sync(dev->parent);
 	return size;
@@ -202,7 +202,8 @@ static __maybe_unused ssize_t coresight_cti_reg_store(struct device *dev,
 	(&((struct cs_off_attribute[]) {				\
 	   {								\
 		__ATTR(name, 0444, coresight_cti_reg_show, NULL),	\
-		offset							\
+		offset,							\
+		0							\
 	   }								\
 	})[0].attr.attr)
 
@@ -211,7 +212,8 @@ static __maybe_unused ssize_t coresight_cti_reg_store(struct device *dev,
 	   {								\
 		__ATTR(name, 0644, coresight_cti_reg_show,		\
 		       coresight_cti_reg_store),			\
-		offset							\
+		offset,							\
+		0							\
 	   }								\
 	})[0].attr.attr)
 
@@ -219,7 +221,8 @@ static __maybe_unused ssize_t coresight_cti_reg_store(struct device *dev,
 	(&((struct cs_off_attribute[]) {				\
 	   {								\
 		__ATTR(name, 0200, NULL, coresight_cti_reg_store),	\
-		offset							\
+		offset,							\
+		0							\
 	   }								\
 	})[0].attr.attr)
 
@@ -386,7 +389,7 @@ static ssize_t inen_store(struct device *dev,
 
 	/* write through if enabled */
 	if (cti_is_active(config))
-		cti_write_single_reg(drvdata, CTIINEN(index), val);
+		cti_write_single_reg_index(drvdata, CTIINEN, index, val);
 
 	return size;
 }
@@ -427,7 +430,7 @@ static ssize_t outen_store(struct device *dev,
 
 	/* write through if enabled */
 	if (cti_is_active(config))
-		cti_write_single_reg(drvdata, CTIOUTEN(index), val);
+		cti_write_single_reg_index(drvdata, CTIOUTEN, index, val);
 
 	return size;
 }
diff --git a/drivers/hwtracing/coresight/coresight-cti.h b/drivers/hwtracing/coresight/coresight-cti.h
index ef079fc18b72..634bdce5cdfd 100644
--- a/drivers/hwtracing/coresight/coresight-cti.h
+++ b/drivers/hwtracing/coresight/coresight-cti.h
@@ -30,8 +30,8 @@ struct fwnode_handle;
 #define CTIAPPSET		0x014
 #define CTIAPPCLEAR		0x018
 #define CTIAPPPULSE		0x01C
-#define CTIINEN(n)		(0x020 + (4 * n))
-#define CTIOUTEN(n)		(0x0A0 + (4 * n))
+#define CTIINEN			0x020
+#define CTIOUTEN		0x0A0
 #define CTITRIGINSTATUS		0x130
 #define CTITRIGOUTSTATUS	0x134
 #define CTICHINSTATUS		0x138
@@ -217,8 +217,6 @@ int cti_enable(struct coresight_device *csdev, enum cs_mode mode,
 int cti_disable(struct coresight_device *csdev, struct coresight_path *path);
 void cti_write_all_hw_regs(struct cti_drvdata *drvdata);
 void cti_write_intack(struct device *dev, u32 ackval);
-void cti_write_single_reg(struct cti_drvdata *drvdata, int offset, u32 value);
-u32 cti_read_single_reg(struct cti_drvdata *drvdata, int offset);
 int cti_channel_trig_op(struct device *dev, enum cti_chan_op op,
 			enum cti_trig_dir direction, u32 channel_idx,
 			u32 trigger_idx);
@@ -231,6 +229,46 @@ struct coresight_platform_data *
 coresight_cti_get_platform_data(struct device *dev);
 const char *cti_plat_get_node_name(struct fwnode_handle *fwnode);
 
+static inline void __iomem *__reg_addr(struct cti_drvdata *drvdata,
+				       u32 off, u32 index)
+{
+	return drvdata->base + off + index * sizeof(u32);
+}
+
+#define reg_addr(drvdata, off)		__reg_addr((drvdata), (off), 0)
+#define reg_index_addr(drvdata, off, i)	__reg_addr((drvdata), (off), (i))
+
+static inline u32 cti_read_single_reg_index(struct cti_drvdata *drvdata,
+					    u32 off, u32 index)
+{
+	u32 val;
+
+	CS_UNLOCK(drvdata->base);
+	val = readl_relaxed(reg_index_addr(drvdata, off, index));
+	CS_LOCK(drvdata->base);
+
+	return val;
+}
+
+static inline u32 cti_read_single_reg(struct cti_drvdata *drvdata, u32 off)
+{
+	return cti_read_single_reg_index(drvdata, off, 0);
+}
+
+static inline void cti_write_single_reg_index(struct cti_drvdata *drvdata,
+					      u32 off, u32 index, u32 value)
+{
+	CS_UNLOCK(drvdata->base);
+	writel_relaxed(value, reg_index_addr(drvdata, off, index));
+	CS_LOCK(drvdata->base);
+}
+
+static inline void cti_write_single_reg(struct cti_drvdata *drvdata,
+					u32 off, u32 value)
+{
+	cti_write_single_reg_index(drvdata, off, 0, value);
+}
+
 /* Check if a cti device is enabled */
 static inline bool cti_is_active(struct cti_config *cfg)
 {
diff --git a/drivers/hwtracing/coresight/coresight-priv.h b/drivers/hwtracing/coresight/coresight-priv.h
index dddac946659f..cb4736324c04 100644
--- a/drivers/hwtracing/coresight/coresight-priv.h
+++ b/drivers/hwtracing/coresight/coresight-priv.h
@@ -58,6 +58,7 @@ struct cs_pair_attribute {
 struct cs_off_attribute {
 	struct device_attribute attr;
 	u32 off;
+	u32 index;
 };
 
 ssize_t coresight_simple_show32(struct device *_dev, struct device_attribute *attr, char *buf);
@@ -67,7 +68,8 @@ ssize_t coresight_simple_show_pair(struct device *_dev, struct device_attribute
 	(&((struct cs_off_attribute[]) {				\
 	   {								\
 		__ATTR(name, 0444, coresight_simple_show32, NULL),	\
-		offset							\
+		offset,							\
+		0							\
 	   }								\
 	})[0].attr.attr)
 
-- 
2.43.0


