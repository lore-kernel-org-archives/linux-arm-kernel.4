Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6D7606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nmef3UNd;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Talu2ViN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZIg1swF4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NUTsg8zLS31nye6yWrMQw5nz9AjwbqkoeMtYc+0tD/E=; b=Nmef3UNd/3iX6v
	oieg0sqLu7KXYJVQSrAX3XPj8q2FRh0EA/xzKIMuiy8CgmMqhi4nsNwIgElDXqRwBZa8HGuXZJUIJ
	Gjd1z/WwPU53MqyzPEapvYunC9w6TFTaL0kDye45kJaT9hzqCQKf99pb3H5I8mhYcGbyVyYyFRUgg
	0KjakGPKJ8CaVgnXAKUS9DdXtKxgENmAeJB79Gl1k6TKqAa0pvYrge1iVzMyjRW17omilpb44aRgC
	8EEDWhlLde0kSqjENqAdGLKPl8KodRh3Swtrr6QK7bdygZtAZhRIkjK7nfQ2pua2bhDC364rhp0h7
	88+ID/7xSkWyKLJm/Ogw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCfQ-00000006B8V-0Upn;
	Tue, 01 Dec 2026 01:28:24 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCfC-00000006B6g-417d
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:28:13 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10Wmhc3847306
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 01:28:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NUTsg8zLS31nye6yWrMQw5nz9AjwbqkoeMtYc+0tD/E=; b=Talu2ViN4tKw6qrn
	/uTAlFu9GJVWGNWYfRcCqIwSHLWHKl3wfm+Ssd0XcQHWnSOA8zuzu+Na2+pRVj7r
	vKMgusHxwJYd1OruPPOHNxnYJDhWVWILvl8t8BKWDozo0aaMm9l5Ju4aXlPhgCDF
	dLcqXoXIoXO/VLzZrsgLX9IY48Gk02IGtv/nx9WeL7awoEKd5l7iHxE/Yrzp908k
	KvBjb5QdtxA/8BS4E+WBidX7PSJwBCScK5D/4RxpFpxDj+8piJXKouB7gb6Fznwt
	tNzB1f2K2qwDZn0yl4hla7y/H4UA+UbbOiMHCi+apJ4Blis8DJxHR+S7cmil7f0j
	4XswNg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793ke6p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 01:28:09 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso8637213a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796088489; x=1796693289; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUTsg8zLS31nye6yWrMQw5nz9AjwbqkoeMtYc+0tD/E=;
        b=ZIg1swF477QcUbj1HBzu7yInnGHGh4UpdAFEiTTAjYL/+hMKc6UOlEb8kxAPDGjwSY
         zLdwL3JiCB36Dw+LYKoy4s6irR+eOY8ISLzYzCOyx0aGPVaiCQla/fnvXfFIEG3C39G1
         alEMg2i7FY4mp6qq/k334Rs8/QSJfu499pR6tYqErhy7l3aAcxJ4ZNg9QKmxdjRvCFLq
         x82GWUD4CiJHR+VsT74T9ow3GDH8mKpWteKIQZp5LNVlywmSyMiiCMtd05y8K/LV7L0h
         4kI+T6yb9rh/ewt5ob+9FnpRf71ohB4LUH/msAZnWbQCO8aisEcPtihORj7nLCe9yE9A
         G8zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796088489; x=1796693289;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NUTsg8zLS31nye6yWrMQw5nz9AjwbqkoeMtYc+0tD/E=;
        b=GDX/sxScjsEXur8GUdKVoeRu0ZH8mabWh1WWOt1/JazrnezlgQCm0RamHF+PvQtrj/
         4+U1c+mxate0aGsDq1vlM0xU9ydl3NNiJ2dOINqDyN5DgYOSV5gmjQZGT3h3DwcCOPKx
         Igpfm/J79/u+rwne1HdA5QmWOfs05ln77yRictPpZrAk+5wtKLwe3TmD+c/3QCxi8GSm
         mAGpe55IM2UMQPmU4Mt0YOSRZZL7DllR8YbbOeKop5s7BSR4pXlqqUyT9gFejPBSZ6kt
         yLP8pVRBapGXfSx0Yw3GS6VAMegKZspVQ8zO2gP0MhdTNuc6E2FN9S1NMT5Wt0KlOEyJ
         PRHw==
X-Forwarded-Encrypted: i=1; AL+hErGtqv94t/ch0GeznX9masK3xD+bMHzNt0YH2KRyowOXftYD70JzdkQ0RZv0jczpTYiHnLv/GaZ7aUJ8KZt9F9J9@lists.infradead.org
X-Gm-Message-State: APuU4Z+qq4PkbCZ3V9OhAJfZFR/2ArJdYNt+ZS/CkT8A4eQpsoQ6cwjp
	hncFqGIpuF+BGtMZMYQpfLop+VwyRV85ANoy0S1LLOvEY5sR5UZyQxlAg9gOYfCSY0zoE6Z2paU
	zZ7U+68e8QYUyRCwjPiiU4VUmSv1RhK991xSxLgUijV1jp0dvma2E7Eya00RWdPazZD9IllM0pF
	XyxA==
X-Gm-Gg: AZFdTZdn0ER0Gi2LrhmbP9nr5TfflafZJoIy4jcDtkUoy/ASzKD+DIoimx+tXpIYgXp
	pUYOGuXCY2RIU3uRtiXSrVMQiaBRp3nLXZBBrYWxABwqxPSmLbBb9fIsNwPkroDBjM40A0P0oaK
	bvrZpwyunbWWpn/kBIKVOELgQy/TvWvD4A0eqsFj+P31OGfPP8mjDHuPF/G3NgVsV+H2ppdJ4/p
	vsvF4THRr/uTsIAPldpt7OsdHP3NrORWCffl7iXH88uS6cOfQWjOmeHieuz8iqxmuU8eLinUC+n
	WQNQ+j2oYiXibH00Jk7lQXgfJA2T4e1KqHSBNC3D3da9dExYm1xwRDaoHi6QK6700HSyMLR/wKr
	zTyF3fIGuxpDnmS/x6VIACxugTPvnYyJt/ABQbycVy0J2rnO03qUUk8dVvfOZWstD2uYRN2huhI
	Q1F2MVMfutZD3mZSxr4fFDtuDYSOC/CDRYODg=
X-Received: by 2002:a17:90b:390b:b0:3b4:1336:4f6c with SMTP id 98e67ed59e1d1-3b41c7b6994mr33252604a91.2.1796088489003;
        Mon, 30 Nov 2026 17:28:09 -0800 (PST)
X-Received: by 2002:a17:90b:390b:b0:3b4:1336:4f6c with SMTP id 98e67ed59e1d1-3b41c7b6994mr33252575a91.2.1796088488493;
        Mon, 30 Nov 2026 17:28:08 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm61331800a91.8.2026.11.30.17.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:28:08 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 09:27:22 +0800
Subject: [PATCH v2 1/2] coresight: tmc: register the crash data interface
 only on probe success
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-fix-tmc-issues-v2-1-e3fdf7ab0ed5@oss.qualcomm.com>
References: <20261201-fix-tmc-issues-v2-0-e3fdf7ab0ed5@oss.qualcomm.com>
In-Reply-To: <20261201-fix-tmc-issues-v2-0-e3fdf7ab0ed5@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Tanmay Jagdale <tanmay@marvell.com>,
        Anil Kumar Reddy <areddy3@marvell.com>,
        Linu Cherian <lcherian@marvell.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        Jie Gan <jie.gan@oss.qualcomm.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796088480; l=3481;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=EK0FyfZeTY/ZuWh/amXVeEBXlajuSpudVsUOjx70Pvk=;
 b=rGpBkYaJXO/Ra260i1QqytCXM6q5X9sToW0K5df1tkhOFAaQPH5UfSxau4wTy1PHTTG6kb+Yx
 GQ8ktYGfodrCbudhHd0ZqB1Lw6Yl9TCEEeBO3D8fSn4bIquwGMMYeMb
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwNSBTYWx0ZWRfX5svqGrfB6RxO
 CQ66qWjw89MjQxTs2Qy57JOp6F5v127le3711IYo1w/LONrp4bBUmdIB7IKaxNNS6BIlqeH8h/1
 S95AitOatgHjvZL/AXI4glLnAB6dzEw=
X-Proofpoint-ORIG-GUID: zMIkii9p_Yd2jxWxeTDnlX6ibIBEjDs3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwNSBTYWx0ZWRfX3VTi/K2Jj+mb
 j5ApBfBccBWgD88cl1KorpHi8kRDc+CuJynesVDS1GkzsxbnDLwDOD/hBMnO4SU0ZFRe4PmJUj0
 r8tcAKLfkQFCHEQGvH6i/1HQS0oynPDYF87MYEHgts/dGysat6LOH0+tj7V0d+Y+Dp8KDT80B2L
 OxmEFDhSHD4C28xuJeUIzLaaFR+y+U3uGkQh+9CKMk6fwImvXpJOP8fLnHGfG01z5XB2DsgGude
 fvyaeYh79ZpztFI6FJOVZZ3gPDTf4iW48DsgYVUrHM8CoMdNoVf8T74G0Wi7jttYDd1sNsjM09W
 4rMATLsfT7ObTlGDioi8uDR9vy+aI54bGM3/bhTAC5pIGUa7HT57/bj4nRB+A+QlAz0HwUKHurk
 nBvTm8N/bEDKKE2ZZswS1F9W8h7tyhggmEOXXymDjnDq6VeGg8liUqdeAnFpLe8Dj11K3JJxP8a
 tj2XHSga7SLonMyvdnA==
X-Proofpoint-GUID: zMIkii9p_Yd2jxWxeTDnlX6ibIBEjDs3
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0e22a9 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ZwxBuWNCznjxVwoO1JEA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010005
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_172812_471280_51AB4CF9 
X-CRM114-Status: GOOD (  18.46  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The crash data interface is registered after the out label of
__tmc_probe(), which every error path jumps to. When the probe fails
while the reserved regions hold valid crash data,
is_tmc_crashdata_valid() and tmc_prepare_crashdata() log through
drvdata->csdev, which is then NULL, an error pointer or an unregistered
device, and register_crash_dev_interface() can register a misc device
whose driver data is freed when the probe failure is unwound.

Only register the crash data interface once the probe has succeeded.
The out label then only returns the error code, so return directly
from the error paths instead.

Fixes: d58a70bdab57 ("coresight: tmc: Add support for reading crash data")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-f23df7b7-bae5-4fa0-96ef-4e83632058e8
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c | 37 +++++++++---------------
 1 file changed, 13 insertions(+), 24 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 0ef4b817b297..7ed1a9720a0e 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -784,14 +784,10 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 	if (ret)
 		return ret;
 
-	ret = -ENOMEM;
-
 	/* Validity for the resource is already checked by the AMBA core */
 	base = devm_ioremap_resource(dev, res);
-	if (IS_ERR(base)) {
-		ret = PTR_ERR(base);
-		goto out;
-	}
+	if (IS_ERR(base))
+		return PTR_ERR(base);
 
 	drvdata->base = base;
 	desc.access = CSDEV_ACCESS_IOMEM(base);
@@ -831,7 +827,7 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		desc.ops = &tmc_etr_cs_ops;
 		ret = tmc_etr_setup_caps(dev, devid, &desc.access);
 		if (ret)
-			goto out;
+			return ret;
 		idr_init(&drvdata->idr);
 		mutex_init(&drvdata->idr_mutex);
 		dev_list = "tmc_etr";
@@ -846,30 +842,23 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		break;
 	default:
 		pr_err("%s: Unsupported TMC config\n", desc.name);
-		ret = -EINVAL;
-		goto out;
+		return -EINVAL;
 	}
 
 	desc.name = coresight_alloc_device_name(dev_list, dev);
-	if (!desc.name) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	if (!desc.name)
+		return -ENOMEM;
 
 	pdata = coresight_get_platform_data(dev);
-	if (IS_ERR(pdata)) {
-		ret = PTR_ERR(pdata);
-		goto out;
-	}
+	if (IS_ERR(pdata))
+		return PTR_ERR(pdata);
 	dev->platform_data = pdata;
 	desc.pdata = pdata;
 
 	coresight_clear_self_claim_tag(&desc.access);
 	drvdata->csdev = coresight_register(&desc);
-	if (IS_ERR(drvdata->csdev)) {
-		ret = PTR_ERR(drvdata->csdev);
-		goto out;
-	}
+	if (IS_ERR(drvdata->csdev))
+		return PTR_ERR(drvdata->csdev);
 
 	drvdata->miscdev.name = desc.name;
 	drvdata->miscdev.minor = MISC_DYNAMIC_MINOR;
@@ -877,14 +866,14 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 	ret = misc_register(&drvdata->miscdev);
 	if (ret) {
 		coresight_unregister(drvdata->csdev);
-		goto out;
+		return ret;
 	}
 
-out:
 	if (is_tmc_crashdata_valid(drvdata) &&
 	    !tmc_prepare_crashdata(drvdata))
 		register_crash_dev_interface(drvdata, desc.name);
-	return ret;
+
+	return 0;
 }
 
 static int tmc_probe(struct amba_device *adev, const struct amba_id *id)

-- 
2.34.1


