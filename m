Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D68606A332
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i6e1TAiY;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FTwJn+rp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SvTAYvkd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8KLnFjASOT4m8pRefdpc1S7mpwM55iILK1PaKDtIbxk=; b=i6e1TAiYE60tRa
	ZvFfT0Xh/vbUvSJes3eGx5JvRVFn3ngnNYfWeBfWy1vpUyNyEMOQHktnB8FCeJ+P/qykLe+W3uRP0
	SWbr7XBq/8PTJa9NzLGM6DIxjDGNqq5hsUIzkd2idynFiEz1P/8xq+46YSXyE5IsFPl5tCes0gWhX
	jLJ6ag+r9ElRnuJ4nD/ai7+xJ9wja9r0Gy0ZHtmYpElx77/z0BuZ4Z8tz8PxNMbGD8GQ+4tDAP/Ng
	id7JEFtBQNzQmztmZvSiAWobKOexGH+92CysC7VJ28SgSgLEdQUD7ytdSmrULPkxptSYGYAkNLPEd
	gPsZGQlqEqg2Ybj2Okzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCce-0000000H5ck-2O15;
	Thu, 17 Dec 2026 14:38:20 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCcX-0000000H5Zv-3Bke
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:38:16 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQgxX3295527
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:38:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=8KLnFjASOT4
	m8pRefdpc1S7mpwM55iILK1PaKDtIbxk=; b=FTwJn+rpu3cOoD73Jy0zyK4uYa2
	W3fZotlyF+cx/81dvbCBAGh+hrGn6mqZbZj6JiYzEhyNM6rqzTsxz8yTj6lrIpPG
	Osuapn/oJuFKIQSJdNT7qKkG/cTY0D7JgH7G+e/l6hx56Y9uOwkkD8OZiQFm5yC3
	CSyFsnvhFtEcxnBbeBM9dN0di6JEt6nus2kmz7xW6FL6uMKs8l6yi0yGXCi47IsW
	roaVmwUoHNXubuGhRYL+xspXo7lJCtbKV9s81i7cxV4h1t4KC39hhOnyjcWKDVUI
	Wf/ZO5nvuNyvkAS2/bDUTbNvDTfn9VZEGEtxm7mOpyuH78154wwphYgQoqQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e4cw4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:38:12 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so1290676eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797518292; x=1798123092; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8KLnFjASOT4m8pRefdpc1S7mpwM55iILK1PaKDtIbxk=;
        b=SvTAYvkdHM4cNykRx3zF6FLyyOXNjvUvnQKe3EKmQS0U1TrqleAEa0OkMCKVuGA3N6
         E/uGs1QU5OcPiD5FfaFL/JPIb8jWjTiFWzGunvTPl+mWoPzV0pwhw7LzX2r1/ktHnw+d
         aZQAKrAaAdUeydioNdpPfZ9mXrI1MYo5Ot9Oz2jiKWw1nFSkF7ZzaUlbCmYkZTiwAHAK
         h6qEp9xKIQEH10+cR10BcUVdN2l6IXQHJOU43lPsjK7gVAXaE2k2V4atXKr7L6Qsxj7b
         lexIzQl/6aLUhMe0PJQ23otkYu1qOZGOi3830Blmuo5tO74PECjP1OazHlVJNwvHING9
         e9Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518292; x=1798123092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8KLnFjASOT4m8pRefdpc1S7mpwM55iILK1PaKDtIbxk=;
        b=optG6ouTkULFbh6XibOh9L9hDCPtRxXu0fWUJCEKbiFnVdy3js20P5+6ugVs1Jl7RW
         laQmC+mKCSEh47wfH8qEfx9JHwiLbMRD++EtbX7VD8WgtUoSbZqEkn3bhL6TCwxMuLvX
         Bp3gcZB5JCwDPqhh4yqTdGgoB/zrCL4R9Nzipn1Wv+A+uSgzpUQ7eBMklm49yIBEX223
         VK7Qddo1Q6xioJTgL5+OdVOVMBSeE6ldc1uVgLm03wR6SWdlxGIfDw77eK/W3N1CZ0je
         YxaTKkzgaFgg0J1e3UrB3S65URGX9a9Oq1gc+y/7A+8TdmJUOwvPLxZtQVTn/WAYFTkj
         ul4g==
X-Forwarded-Encrypted: i=1; AL+hErHRpmhdp5OM191MxzS/taRN8O30/7uVa+EcL4xW5Hnzr3/myASKzjdmzf7DnB9cfl5VhrWkFjIfuVyyBMcQ4665@lists.infradead.org
X-Gm-Message-State: AB4q+uEW5RzOvuPrDBiyub0drDZwtUj9YeTzjLrCKTRM2p033CF+Wil/
	9Gv0aU3nEBAygdp5O40Mfb0mN4nZ69pyoEOBWyK+8WQsKeDuK0mUgHbvuqUBDy2JIguJfnJwjZb
	3CU+w4TSjDFbeMOLNyUelFzAZJBkEdicfuhNTCeFOii+/YrnUlSRQDga2MP3rMsNmC/fKAr1Fij
	+6tA==
X-Gm-Gg: AZFdTZeCc28lGYLYsaMVfvdi8QDP+aNbcWx4T7FdDauEvRKDGfL6lRH1w+EYm/eVcMG
	2U58Up8aRLpdSb1h5ObNYSmz/XIA/sEp8REEo6mghqg9XqdcoWm2+J2EtCI8NFRhX+ryVu1Hxq4
	mCZR71QZ6NZAV3Sz7r4sHOlFifYG7mshCabRtb7IV+WfSaeQ4hkijcxga87yzR1FtKsOt+XSDPh
	2IR5oEbsuT60J/+aDYoozj4q8v/+8tlhY5IZtd1/EdsxV7lvByCLAZ6mlEr4WHAeyNIYzbx+nst
	deLpljCtAjn01IUgPuBzkqvpEbAEG43GsM6tREL8I3V3bNp3MnhiTo55xYShxcoijHDHGgSlPTz
	1rYr3OfR1tkq+CkWoteVk+ijy6vMKkLTmKbx5TGDKtLq7SA4ax1BkxMqMXoUXmXmn+e34Se3Rco
	Dhv8cefRd6IsFINRqFNwSTr/98Ej1zahXAYQs=
X-Received: by 2002:a05:701a:6987:20b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1bc09e4874emr1676196c88.29.1797518291623;
        Thu, 17 Dec 2026 06:38:11 -0800 (PST)
X-Received: by 2002:a05:701a:6987:20b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1bc09e4874emr1676159c88.29.1797518290926;
        Thu, 17 Dec 2026 06:38:10 -0800 (PST)
Received: from hu-jinlmao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841be541sm18094635c88.10.2026.12.17.06.38.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:38:10 -0800 (PST)
From: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Cc: Yingchao Deng <yingchao.deng@oss.qualcomm.com>,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        jinlong.mao@oss.qualcomm.com
Subject: [PATCH v11 4/5] coresight: cti: expose banked sysfs registers for Qualcomm extended CTI
Date: Thu, 17 Dec 2026 06:37:56 -0800
Message-Id: <20261217143757.1367045-5-jinlong.mao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
References: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23f3d4 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=7CQSdrXTAAAA:8 a=yoa6GI8vE20v00mW0vsA:9 a=scEy_gLbYbu1JhEsrz4S:22
 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: lhN6NxWEiJMAQU4BIq2rdYsOBY0U_DxY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfX6lndQZGQeYCc
 Rx07C55P9uJ9IPYaVzLlmOnLX/BfQN+KPp6g/h8ulVXdRmuxlkkiU3mwCPKhx2erHP4Y7enI4Ue
 uVXapbm005TthYpxTPkS3g5G2bXfVTM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfX8euQB7mEPMdm
 89RXohsxY6uTftYrxL+dkC0L8YiyF7J9cQe9C1VRvYle5ul5G6rmkMPhV7K9JLx23uO7VwipPMK
 uIkKiRHMCo7wWT7jO1Jnc2zRv7jKzZ/Kstz6n63sjuENQSfYslpV4eRrXrnlIE4s0lxi2Ilf9aa
 EDLaQ+fxQKTIBehkhinXMZDZTvL+aK2siSAUsRlZ53uxBBB2/MyV9O7/+pYJ+7NRY9Yb1/I/E0y
 L3ezGTse2ost8L9zFSgrVtQxECfDo+MQAxZe2KGWlT3O5ncH0fmQkLC1AbOXp+t7zmgUGvw4nXM
 GBEfONMMvI5VtAH6SqyQ5cXM+t0cQhqR5Sq0rzy+yBQOOchp32Wmr91PMkOjdEzdTma/+MzUFY5
 EOOvjo6GrWad0t/gbvX7OuIfptp4szNTMSiTwVmBQJB16qbA+IeFm+5483qBxcoTK8P6WVBblyn
 anROoep5GLnBBq50U8Q==
X-Proofpoint-ORIG-GUID: lhN6NxWEiJMAQU4BIq2rdYsOBY0U_DxY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1011 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_063813_921981_10804FF5 
X-CRM114-Status: GOOD (  18.04  )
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

Qualcomm extended CTI implements banked trigger status and integration
registers, where each bank covers 32 triggers. Multiple instances of
these registers are required to expose the full trigger space.

Add coresight_cti_reg_index(), coresight_cti_reg_rw_index(), and
coresight_cti_reg_wo_index() macros that carry the bank index in the
cs_off_attribute.index field, keeping the base offset and index
separate rather than encoding them together.

Add static sysfs entries for the banked CTI registers and control
their visibility based on the underlying hardware configuration.
Visibility is determined by comparing the attribute's index against
the number of banks implied by nr_trig_max (32 triggers per bank).
Registers beyond the hardware capacity are hidden, preserving the
existing ABI on standard ARM CTIs while exposing the full register
set on Qualcomm CTIs.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: Yingchao Deng <yingchao.deng@oss.qualcomm.com>
Signed-off-by: Mao Jinlong <jinlong.mao@oss.qualcomm.com>
---
 .../hwtracing/coresight/coresight-cti-sysfs.c | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-cti-sysfs.c b/drivers/hwtracing/coresight/coresight-cti-sysfs.c
index 8616c200dce0..ec171604b07d 100644
--- a/drivers/hwtracing/coresight/coresight-cti-sysfs.c
+++ b/drivers/hwtracing/coresight/coresight-cti-sysfs.c
@@ -207,6 +207,15 @@ static __maybe_unused ssize_t coresight_cti_reg_store(struct device *dev,
 	   }								\
 	})[0].attr.attr)
 
+#define coresight_cti_reg_index(name, offset, idx)			\
+	(&((struct cs_off_attribute[]) {				\
+	   {								\
+		__ATTR(name, 0444, coresight_cti_reg_show, NULL),	\
+		offset,							\
+		idx							\
+	   }								\
+	})[0].attr.attr)
+
 #define coresight_cti_reg_rw(name, offset)				\
 	(&((struct cs_off_attribute[]) {				\
 	   {								\
@@ -217,6 +226,16 @@ static __maybe_unused ssize_t coresight_cti_reg_store(struct device *dev,
 	   }								\
 	})[0].attr.attr)
 
+#define coresight_cti_reg_rw_index(name, offset, idx)			\
+	(&((struct cs_off_attribute[]) {				\
+	   {								\
+		__ATTR(name, 0644, coresight_cti_reg_show,		\
+		       coresight_cti_reg_store),			\
+		offset,							\
+		idx							\
+	   }								\
+	})[0].attr.attr)
+
 #define coresight_cti_reg_wo(name, offset)				\
 	(&((struct cs_off_attribute[]) {				\
 	   {								\
@@ -226,6 +245,15 @@ static __maybe_unused ssize_t coresight_cti_reg_store(struct device *dev,
 	   }								\
 	})[0].attr.attr)
 
+#define coresight_cti_reg_wo_index(name, offset, idx)			\
+	(&((struct cs_off_attribute[]) {				\
+	   {								\
+		__ATTR(name, 0200, NULL, coresight_cti_reg_store),	\
+		offset,							\
+		idx							\
+	   }								\
+	})[0].attr.attr)
+
 /* coresight management registers */
 static struct attribute *coresight_cti_mgmt_attrs[] = {
 	coresight_cti_reg(devaff0, CTIDEVAFF0),
@@ -515,18 +543,36 @@ static struct attribute *coresight_cti_regs_attrs[] = {
 	&dev_attr_appclear.attr,
 	&dev_attr_apppulse.attr,
 	coresight_cti_reg(triginstatus, CTITRIGINSTATUS),
+	coresight_cti_reg_index(triginstatus1, CTITRIGINSTATUS, 1),
+	coresight_cti_reg_index(triginstatus2, CTITRIGINSTATUS, 2),
+	coresight_cti_reg_index(triginstatus3, CTITRIGINSTATUS, 3),
 	coresight_cti_reg(trigoutstatus, CTITRIGOUTSTATUS),
+	coresight_cti_reg_index(trigoutstatus1, CTITRIGOUTSTATUS, 1),
+	coresight_cti_reg_index(trigoutstatus2, CTITRIGOUTSTATUS, 2),
+	coresight_cti_reg_index(trigoutstatus3, CTITRIGOUTSTATUS, 3),
 	coresight_cti_reg(chinstatus, CTICHINSTATUS),
 	coresight_cti_reg(choutstatus, CTICHOUTSTATUS),
 #ifdef CONFIG_CORESIGHT_CTI_INTEGRATION_REGS
 	coresight_cti_reg_rw(itctrl, CORESIGHT_ITCTRL),
 	coresight_cti_reg(ittrigin, ITTRIGIN),
+	coresight_cti_reg_index(ittrigin1, ITTRIGIN, 1),
+	coresight_cti_reg_index(ittrigin2, ITTRIGIN, 2),
+	coresight_cti_reg_index(ittrigin3, ITTRIGIN, 3),
 	coresight_cti_reg(itchin, ITCHIN),
 	coresight_cti_reg_rw(ittrigout, ITTRIGOUT),
+	coresight_cti_reg_rw_index(ittrigout1, ITTRIGOUT, 1),
+	coresight_cti_reg_rw_index(ittrigout2, ITTRIGOUT, 2),
+	coresight_cti_reg_rw_index(ittrigout3, ITTRIGOUT, 3),
 	coresight_cti_reg_rw(itchout, ITCHOUT),
 	coresight_cti_reg(itchoutack, ITCHOUTACK),
 	coresight_cti_reg(ittrigoutack, ITTRIGOUTACK),
+	coresight_cti_reg_index(ittrigoutack1, ITTRIGOUTACK, 1),
+	coresight_cti_reg_index(ittrigoutack2, ITTRIGOUTACK, 2),
+	coresight_cti_reg_index(ittrigoutack3, ITTRIGOUTACK, 3),
 	coresight_cti_reg_wo(ittriginack, ITTRIGINACK),
+	coresight_cti_reg_wo_index(ittriginack1, ITTRIGINACK, 1),
+	coresight_cti_reg_wo_index(ittriginack2, ITTRIGINACK, 2),
+	coresight_cti_reg_wo_index(ittriginack3, ITTRIGINACK, 3),
 	coresight_cti_reg_wo(itchinack, ITCHINACK),
 #endif
 	NULL,
@@ -537,10 +583,22 @@ static umode_t coresight_cti_regs_is_visible(struct kobject *kobj,
 {
 	struct device *dev = kobj_to_dev(kobj);
 	struct cti_drvdata *drvdata = dev_get_drvdata(dev->parent);
+	struct device_attribute *dev_attr;
+	struct cs_off_attribute *cti_attr;
+	int max_bank;
 
 	if (attr == &dev_attr_asicctl.attr && !drvdata->config.asicctl_impl)
 		return 0;
 
+	dev_attr = container_of(attr, struct device_attribute, attr);
+	if (dev_attr->show == coresight_cti_reg_show ||
+	    dev_attr->store == coresight_cti_reg_store) {
+		cti_attr = container_of(dev_attr, struct cs_off_attribute, attr);
+		max_bank = DIV_ROUND_UP(drvdata->config.nr_trig_max, 32);
+		if (cti_attr->index >= max_bank)
+			return 0;
+	}
+
 	return attr->mode;
 }
 
-- 
2.43.0


