Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C27F606A331
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=spe/MHmE;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mTeMFVtk;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U1wHMX/s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lVFmEeMrP6jyH9/2Rn6AqHrmPMh147U52R6tfe56kFw=; b=spe/MHmEafMJJe
	C/IrPHAo3jZk9EwtD9dc8mvlzodSIQpK7MqBrMDYumDNXTRB061R68zsjH3Bcnk89MnWEIhMRR1Ga
	HeIQ/nyVqYiDarJlnghhdBtSxq2OsOGqfhdS6Wz2gCzMPKcf1ZodL7KuOrPFGRDti07iXuqg0Ed2E
	gCgRI2ICtc8UjeMCIabJ9iY6NoiBT76fVlocTI6la60qZdnO9K0li6sijzo6bLzsP4jfh1AfQSf+G
	Kd/Jm8FJwtDIEHar+OF+JT4Au6zjI8b+D8R5owJMkgyshDHjhqQnr9aIjsYfRx3miYI895CdLsAEM
	0Pv60PtSndAHJWdI+A7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxb8-00000003v8Z-0MeL;
	Mon, 30 Nov 2026 09:22:58 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxb2-00000003v7T-3RCF
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:22:54 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU8Rb8C2138299
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:22:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lVFmEeMrP6jyH9/2Rn6AqHrmPMh147U52R6tfe56kFw=; b=mTeMFVtkWx9/7iul
	Lf7iLJgBGkaKXVRqViFwhDdk49plhXAZ7OM4Lrx8cQjyR8Ld/ZrXiRR/x4/a+X59
	B9HFYwJziwnKXjbN0VifwaddI0TpXoGUslCcJ9jeVUI5IaPQSnZxzzfYfcYk5buM
	7tqUHRD8p34T7TIF8UWHNruz446NE2gP0UgxkRXsZymOb4G4foyMEw7uiUA2Hi/w
	VUvOWgPvl87UN5C0ia+UjkPmYY26sRGgptRJnBw8Nr85UgxErHjnU9k64cVJ4iV0
	D2HSVSFi4VOM4wG/+yjvFj3D9T5Ks+KejyUcjffL90oFnjS0v3nEA67LdWfH+unZ
	E7p1JQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndr8bd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:22:52 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2efa9aea3c0so137590285ad.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796030572; x=1796635372; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lVFmEeMrP6jyH9/2Rn6AqHrmPMh147U52R6tfe56kFw=;
        b=U1wHMX/st5PadqxQAFBhVjd5nrgEnyItX5U0fkWt0BBRzsoPHEq0fQ71MDo8gK3mRy
         8Zk8gTyGSsQoo1EB5e3r4555wUPAJ6ceTVwPhtMSdD9Aq/6zyrY3ozboR8aioKunT0OD
         tlu1D4PVd4y1tP/7w5qOLYKhwVQE9Vai8KxqLxVikjpYZqXeeLVvvG4xHmYhfWYyQ43T
         Wx9hnXU+B1XhYuwN9nR+Axqs+gWaauuR649pnB91clreZXBv8bdl9kssdmXwN7DFsTR4
         S40LVUo5xsH8tSqxNnWka1adGefHxRHrk4DpYAhDLdn9SSKyZODshQPNbL1FAKgwYABJ
         AmUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030572; x=1796635372;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lVFmEeMrP6jyH9/2Rn6AqHrmPMh147U52R6tfe56kFw=;
        b=KKpqsoysfpBJQuQWLFToJE8XWfaj9rQkdBNEhFiFqiTTYkkWXApNXAWIERBHfqJliw
         QElfC3h3V+996H5FyeMG9jIaHqZWaENNlKMMyXkgJZ7mLOdD3JXl1KY4tTRhbT2P+k7/
         asYGMdbhh2yHhg7+dVXkvLfazplXLObb8cn+4V/VIEZNNJa8KVqnRda7+K+dRgMLuGFQ
         9Cjc/hvqXuEzXHIZLetxz9iXFwvxjXWX3Bp5Fuwb02WFxMy1620TBKVUKpcLPuL2+cSE
         ICSI9qJ/HqBIbWGhbcTk+DjnxkNvpHigSfXbAawWoSrp8EchUIxz11ZJ7K+ktkqbwe75
         Vh8Q==
X-Forwarded-Encrypted: i=1; AL+hErEjjIF7S9970h7lhhEtdou7OtxG8PDfqibdQV3j0wwBEid98GqFjFfxAtPut625Hx8OQf+UVkOlo5KB2i9qm5Iz@lists.infradead.org
X-Gm-Message-State: APuU4Z8USLXp86QjxI6/XPg+Qu9m+mLf6cDTOny7bgeZR/0psxxyVk+S
	iGhlxOriGODfYyBvvwgemakzUU79HPwFnqQK9BqW6zPWkpF1QVHIHO00PwhhSEZRf5FOx/U4HQJ
	3xq15YsI3ca5nd/po3bJpXpEs/Ol1b3e56B2bhFvoie64io2dt7XuRatHN/ziSeBkoOeUZv8bjO
	tiUQ==
X-Gm-Gg: AZFdTZejcEI08QcX3LU7+Za8w3dDHhgyN0GR6lm8SMStBaUlKqpc3tPnEcHEsLha1FE
	wsgZA7ZDBYPPvzszMM1EMm92U2yAW9qgzNwKRnRwO0kyQLFprPp1fPZPp7FrpEWwrZQS9iaqlUM
	Rfyv376xpqcswOK7tBbAHLKLXFma1WhyruYqrX6gmgJmdsWL00HmL+ZrFoSHgpHSBSZhOrho15W
	3NOUxGaiIuc+aRpU8/096gffVHcLqm9U9aUexBloqm+b5x12w1o+7kTsYGJH8UBXjUblEEGbYco
	pGAnwfB09dlgZCWVATf5jwscFN+Tf+aqKqMWJtM+6pW4S2JPMWLBWplBHUqvj7kcpD+SEpK9+rB
	cRuINBvQ/Y5MBKS3o8V8Rc0IawhwFENlIJ5yGuk9UbpBt53rOh+452rN8T0ehBAY8L56y+F3LSp
	kWTALWI/H8fapJ0pWZOco0woOJzA2E0HxpOz4=
X-Received: by 2002:a17:903:b0e:b0:2eb:3599:aa2a with SMTP id d9443c01a7336-2f03f18520amr365662685ad.56.1796030571614;
        Mon, 30 Nov 2026 01:22:51 -0800 (PST)
X-Received: by 2002:a17:903:b0e:b0:2eb:3599:aa2a with SMTP id d9443c01a7336-2f03f18520amr365662385ad.56.1796030571182;
        Mon, 30 Nov 2026 01:22:51 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215d7sm158205475ad.65.2026.11.30.01.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:22:50 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:22:26 +0800
Subject: [PATCH 2/2] coresight: tmc: fix the reserved memory mapping leak
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-fix-tmc-issues-v1-2-fb0893a65bea@oss.qualcomm.com>
References: <20261130-fix-tmc-issues-v1-0-fb0893a65bea@oss.qualcomm.com>
In-Reply-To: <20261130-fix-tmc-issues-v1-0-fb0893a65bea@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796030559; l=2557;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=C3m6kRGPas/BlvagDF4lS8QJR9c0Olc+PixmvTalS5s=;
 b=qQnT6uE4tPV3pp5hcgHiY9lxmPIp2epMyDsCZVBzZyV3gjco+InsSSzsji5DFSQpLeCTvE39t
 peatXv87yzTDa1sQCG1WHMsZWvKqMQKJ/oMsLt2/swF1F8W+nPsib/W
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d406c cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OKUrlbU0kZ522OtpYigA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: KSuRGoW8_nL7M5aeyVHkhuEP4BjU4N2T
X-Proofpoint-ORIG-GUID: KSuRGoW8_nL7M5aeyVHkhuEP4BjU4N2T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfX/GA9jph/mE8f
 sGtH/bKFnzvfLdxtCqEJ8xKuzr+mB7NT+E49HzoFUy4MBJxRNAnCUQh/rtTWTpuvlTMVvYvjOKT
 t6c36rqDtI5N5/twKWZEXvNXAThN5oM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfXyCpf43eXgtuQ
 7ObMnD4t91v7jVmfu4r2gAgYHGq+jS2fm5uyi0jhdPRVEaXTPmRItyCAUL2gc9w0x9d4MHhQt3W
 lrdViCGIpW/xrVESVyCQfAIrIn8V2HTP3R/pUruUCRcVW7YteZ/IKbymF+mg2FRzDxN79FDbtr0
 XmMBsfcuMGUtUBiX+ovYqkIy+4Ec3Z2diEl/Y4clZb16mFBn43Y/nBQZMbRJfXeYH5QR9WnJUWu
 GVVtWcvfRK+DjLxsLCIX/tS43nN1LeY80ST8GX7tQ0bZnw6x5HQgcX4w2r4wNwitw41BaybyPI+
 SKvLe+vFTqN3M4BZr6hn9J5xSvnjHrZ2Dc78m58vF0eT1qyxbmnB51tz6RwBmEOzQ6lqYpEx4wG
 PMGaw8NRnFRt0Gz6W494nibfBzKZaqkeHs9mHWNr50NyHA9Efm0p2F2ttimEJtYu2uFCeEWRVzY
 gfOuENkjAc8jnbNyskw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_012252_871570_7A962F62 
X-CRM114-Status: GOOD (  16.04  )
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

tmc_get_reserved_region() maps the reserved trace buffer and crash
metadata regions with memremap(), but never unmaps them, neither when
the probe fails nor when the device is removed.

Use devm_memremap() so that the mappings are released with the device.
devm_memremap() returns an error pointer on failure, so only store a
mapping once it succeeded, keeping the buffer pointer NULL otherwise as
tmc_has_reserved_buffer() and tmc_has_crash_mdata_buffer() expect.

Fixes: 91a2086aa6d1 ("coresight: tmc-etr: Add support to use reserved trace memory")
Fixes: 6dbcbcfc4496 ("coresight: tmc: Enable panic sync handling")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-f23df7b7-bae5-4fa0-96ef-4e83632058e8
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 754a9b10b7d2..fd653cfbd4ae 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -646,32 +646,33 @@ static void tmc_get_reserved_region(struct device *parent)
 {
 	struct tmc_drvdata *drvdata = dev_get_drvdata(parent);
 	struct resource res;
+	void *vaddr;
 
 	if (of_tmc_get_reserved_resource_by_name(parent, "tracedata", &res))
 		return;
 
-	drvdata->resrv_buf.vaddr = memremap(res.start,
-						resource_size(&res),
-						MEMREMAP_WC);
-	if (IS_ERR_OR_NULL(drvdata->resrv_buf.vaddr)) {
+	vaddr = devm_memremap(parent, res.start, resource_size(&res),
+			      MEMREMAP_WC);
+	if (IS_ERR(vaddr)) {
 		dev_err(parent, "Reserved trace buffer mapping failed\n");
 		return;
 	}
 
+	drvdata->resrv_buf.vaddr = vaddr;
 	drvdata->resrv_buf.paddr = res.start;
 	drvdata->resrv_buf.size  = resource_size(&res);
 
 	if (of_tmc_get_reserved_resource_by_name(parent, "metadata", &res))
 		return;
 
-	drvdata->crash_mdata.vaddr = memremap(res.start,
-					       resource_size(&res),
-					       MEMREMAP_WC);
-	if (IS_ERR_OR_NULL(drvdata->crash_mdata.vaddr)) {
+	vaddr = devm_memremap(parent, res.start, resource_size(&res),
+			      MEMREMAP_WC);
+	if (IS_ERR(vaddr)) {
 		dev_err(parent, "Metadata memory mapping failed\n");
 		return;
 	}
 
+	drvdata->crash_mdata.vaddr = vaddr;
 	drvdata->crash_mdata.paddr = res.start;
 	drvdata->crash_mdata.size  = resource_size(&res);
 }

-- 
2.34.1


