Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B415606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 06:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KtIbXv+r;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EqKfDcu2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=khU4E8+V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Pu0Tmr7YLFl4/JXkm75bSixwJPGEmbecRabWarX44S4=; b=KtIbXv+rtv1Rod
	OO26AwNt4/N/ztJUmYyaQel/MskhSonXyW4Ox6lr0uJVY66Bv6POO4cAFZ8ivNFh/lygOEluTrwCA
	ocGoIH30QHbZLYyUWOp9QlFCRUVvJGhgOZ+ccUs3Q5LsNy8k2ssDlcM43vcSLVBmiZFhVBHZzOLeV
	M9uOBLkL7zlqT8d4WWTAWmauFJE5Je/sYDewKl37p1BzRZOjKW6AlR/iEjtIh2l0ePHhJGlG+9gyr
	V0wli5RL0ApCD8jUrQH3WcPI2bSAJGUiRZhMW5jbfrIWgTMmpiXd4ddN9SQoHZe4oWAQniDaCd7Oi
	lohLYKQr3yVg0mP0wd2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5RP-0000000FtOG-0ld9;
	Thu, 17 Dec 2026 06:58:15 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5RK-0000000FtMS-2o4N
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 06:58:11 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b58f1317959
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:58:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pu0Tmr7YLFl4/JXkm75bSixwJPGEmbecRabWarX44S4=; b=EqKfDcu2hdJZw/HV
	qIft2UxiwbxRLXSrz4WH1Ec0VGpdrKHfCuJWpHN0f7dZumUGj4a0eV5MoCmP9qDd
	An34yKiKS3cOaBK3Yqn+qcGRYdQaRAcU+CfSrabRXwliuRGSA8Vwb5BL3LQhd/tu
	m+GomorXWdQT1BsoxfDlQZoNkFT3SZnVqHDOjuNM8opC+IzcSlIaC2IxnAQTHO1K
	O3/Jwx3Wf/At+GkG1MZeCYkpBnTbRll5Gif4bVnmGz+oHe+4hLoHxWyG3lai89Tl
	VsHayetW+o1C3pmUTVx9gNL3qmLp5mpxbHyH9AA9mkAxhRN+dO8x8TtwRa13AZgI
	aA/ERQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51chcga-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:58:09 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9511fb4efso497391a91.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 22:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797490688; x=1798095488; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pu0Tmr7YLFl4/JXkm75bSixwJPGEmbecRabWarX44S4=;
        b=khU4E8+V79VByhqgMBkFI3A1d+0wct8GyVZlBGwfI8NBZM4Ru3vpbPpBTDyLj0LJSZ
         8WU22PxHNrw+cKseaurZqQm+6iCfYwiRMCZ5O67VgNGZs+nXbq/3AF5LOocf1hnRj83S
         fy7SMfUUBZcNO6dH+5nAvIkQd2RogqDTpZD/0rpjpbSnOR6wak5BqwCOLuQBFdTEj8WK
         FYsPY1sAkRupjHTBou7CWTAaRVQ321GCPzhKkQ6SwGxYpXQAIZ9A6eUGwM/V+J++u0m0
         wOJi+OT75udLhYGpA/Ml5t4rloeOw3chuY/xRLAGYOOxcCZ/2AFb3QynCEBPgUMRFaHG
         yY1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490688; x=1798095488;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pu0Tmr7YLFl4/JXkm75bSixwJPGEmbecRabWarX44S4=;
        b=zFoLhafEhlwi4z4d2VPKRHUljJs/2EJ8wVAvq6Kc5NjqzRo1aS5zCzslkKJq10tmIO
         9zztVFMHHd+7xrfw+bawVUf5vnKhQbnhnKnKyGzSlVPZdqNR7rz9CKrBMflqDXgtQHMw
         N8Naf9WSZx94e8v1TeidpwPQbl89E9Sue/byU9jfqQQwAM+beRJRoxXySE8vW6kVYUk9
         Xr9bGo6vl9eINjIKqcXNUP9O12uk6k0oWgCC5nxD3PULfE71xIpR74uvA0hZmM61JUd7
         1EhukjH0LIw0E6AWySfmGwC2hBPSnP00VIqFIj9J21jGJnbYOxJgxGnYBf/UxZJRI1L2
         LNgA==
X-Forwarded-Encrypted: i=1; AL+hErGjuiRXrhd058j88LnhA3fDf5sV5PUeZBt1g/mDX39jrLqrJg3IQ/9932WTttjOkYMht17WGSHE2fO3PJgAqUgs@lists.infradead.org
X-Gm-Message-State: AB4q+uH4QP1kfhIt0km/hagrDyazvBs/MXEXCymQbzPq4MTarKj3d9Cu
	vfwNSX2qBN900zr5x6eQeV3xNpCK7UzsH/umuU35QxDB6TkBvT0wFI9G7ioOLki7fUJWV5TqZBR
	Top/NIqJWBiAHy2CQvYiq7lX3Oy0F+nRSlcoQDXhRdhjFsP5bhIT78J8sidZFnn82+b4rVedyjW
	iV4w==
X-Gm-Gg: AZFdTZcU4nro1qUd5U1saHtNBsPlD94jBHcYWdB0sQiCNVjZgfvwY4eEGW/mvykl3ng
	e7wgUNByE66ilpnZUYVkany4eP+V0H1TpLmFmd23nDQuO1xZEUlhDqdDiB6vJfUZbdpOyJgg8aG
	g0usxeX5jhd6Glca8AbJitHvgNrzGo6ibhnWS50tQxZsgM/dnOFhLJ0H9GG3tW35Z0AS+BT2sNC
	iMgzw0v6c/rlOFnMq4zU+dpNcACDUWH4GFHBg/vAYKK1xwVsmn6j123kCeoeXdYce6A4y/jjI9F
	ipP4MotpO0B17swH+msLxVO1OKw+4CcoCv4d278LhU2FepETihdXMfNWP3/mju1QaEf0CuOV3Ql
	0ABCJkaoM9qvL7pbcJkE44VdQjME1xsDs/ouUNeYk8peTN6p6+d7FBINz4z6Ohf1Rri17k68ZNf
	8O50cbjVYflbdokcQ37VmuxwxkHt0q/KJRUhn9OIFGKA6UoUprtA==
X-Received: by 2002:a17:90b:52c4:b0:3b8:a67d:9154 with SMTP id 98e67ed59e1d1-3b96ffa5d0amr821016a91.41.1797490688304;
        Wed, 16 Dec 2026 22:58:08 -0800 (PST)
X-Received: by 2002:a17:90b:52c4:b0:3b8:a67d:9154 with SMTP id 98e67ed59e1d1-3b96ffa5d0amr820992a91.41.1797490687828;
        Wed, 16 Dec 2026 22:58:07 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951dad0aesm4247988a91.2.2026.12.16.22.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:58:07 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:57:51 +0800
Subject: [PATCH 1/2] coresight: tmc-etr: Disable the sink when a sysfs read
 is in progress
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-fix-tmc-random-crash-issue-v1-1-72d43527fa98@oss.qualcomm.com>
References: <20261217-fix-tmc-random-crash-issue-v1-0-72d43527fa98@oss.qualcomm.com>
In-Reply-To: <20261217-fix-tmc-random-crash-issue-v1-0-72d43527fa98@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        Jie Gan <jie.gan@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797490680; l=3401;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=txjaXLRTS5BGMUB7ewvyMv4GZCrumKYJ1/MnBYLFuQs=;
 b=fqCq7j/s97PZuuxkBvRXPdaJP2LTX/QFNfFJDydJDrCaIiaFhfzi+lBfsa2QM1ucawoM69F/3
 UHRRal8bfWzBg75ECq8tHjOMR89zeiKWt+Jqg5OjHJ7Yyf2z216X5Ut
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX4TvxX0JlImXf
 7UyDG8OQRK0qHE3bM4sH20p7kmQTdk6xeVpdPlrwueFFCf4gkJYYQX6KAyjVFpwC/gU6c4fIf7C
 bDxA7fMadVDZ27E40THk93tDw/aEx0Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX0w958hdlf67J
 DcOuGMU5XKDPmHpGodwsHlKPnaHJ+q57ucqet7FreT91cJYy51nDZB0MTa5x8Alx9yilh47+7Sp
 ZOmSpshwR/odNVOB7AgrCjXNHURNGGvkyDO06IlW+iMl2fgFIVnc4HokBkfInc40A3CaPtAfqJc
 Gzw9jV7NUr9yxP2hVA0ldI9oRIKexCKbl+vpwl+fc7bcIrkYIJxkHBiqv2lbR0dHF4Loq5O27Nj
 MuH4rq7vFmdv0eXbJ85XrBdKPu4oiQkxIXLJf2phbh6SxgDrO7wMST4LKbRb32PB7Y0A7RkkpnO
 3o+86QBPU1Md2quxQfw5PQ6VKHUP4euU23KBXvEabeZk2FGGfN1LlAbVGiLFGP36HydO/R56RSB
 l+mjHQQM3XeBOpgOPgAMvrvUL0+cO+0RLaZE7J1d7HitdXf9I3t53TKrCFQTaJHEkw6u9FwagZM
 K5rmBCcZPU95UsOtnOQ==
X-Proofpoint-ORIG-GUID: OUjy-JeZf7zJ-gO1HgiWJKmgE1xhzCpo
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b238801 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=PowdoLhcjn69gdlJ:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=L6tj_bpyNddGSlTRIMkA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: OUjy-JeZf7zJ-gO1HgiWJKmgE1xhzCpo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_225810_717382_BC47B807 
X-CRM114-Status: GOOD (  20.67  )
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

A sysfs read of the ETR stops the ETR and syncs its buffer when the sink
is enabled in sysfs mode, and restarts the ETR when the read file is
closed. If the trace path is disabled while the read file is open,
tmc_disable_etr_sink() returns -EBUSY and leaves the sink enabled in
sysfs mode. coresight_disable_path() ignores the error, and the path
drops its runtime PM reference on the ETR anyway. Closing the read file
then restarts an ETR whose clocks may be off: the TMC_STS read in
tmc_wait_for_tmcready() takes a synchronous external abort with the
spinlock held and interrupts disabled, and the system is reset by the
watchdog:

  coresight_timeout_action+0x58
  coresight_timeout+0x14
  tmc_wait_for_tmcready
  __tmc_etr_enable_hw
  tmc_read_unprepare_etr
  tmc_release
  __fput
  __arm64_sys_close

The early return also skips the refcount decrement, so a perf session
that disables the sink while a sysfs read file is open leaves the sink
enabled in perf mode, and it can't be enabled in sysfs mode anymore.

Disable the sink while a read is in progress as well. In sysfs mode the
read has already stopped the ETR and synced the buffer it is reading,
so only release the claim and drop the etr_buf there, and leave the
buffer to the read. When the read file is closed, the sink is seen as
disabled and the buffer is freed instead of the ETR being restarted.

Fixes: 6c6ed1e244c0 ("coresight: tmc: splitting driver in ETB/ETF and ETR components")
Cc: stable@vger.kernel.org
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 361a433e6f0c..8a5d56c78f6c 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1807,11 +1807,6 @@ static int tmc_disable_etr_sink(struct coresight_device *csdev)
 
 	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
 
-	if (drvdata->reading) {
-		raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
-		return -EBUSY;
-	}
-
 	csdev->refcnt--;
 	if (csdev->refcnt) {
 		raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
@@ -1820,7 +1815,21 @@ static int tmc_disable_etr_sink(struct coresight_device *csdev)
 
 	/* Complain if we (somehow) got out of sync */
 	WARN_ON_ONCE(coresight_get_mode(csdev) == CS_MODE_DISABLED);
-	tmc_etr_disable_hw(drvdata);
+	/*
+	 * A sysfs read session has already stopped the ETR and synced the
+	 * sysfs_buf, which it may still be reading: only release the claim
+	 * and the etr_buf then, stopping the ETR again would sync the buffer
+	 * under the reader. The sink is disabled while it's read too, as the
+	 * path drops its runtime PM reference on the ETR, and the session
+	 * frees the buffer when it ends instead of restarting the ETR. In
+	 * perf mode the session doesn't stop the ETR, disable it as usual.
+	 */
+	if (drvdata->reading && coresight_get_mode(csdev) == CS_MODE_SYSFS) {
+		coresight_disclaim_device(drvdata->csdev);
+		drvdata->etr_buf = NULL;
+	} else {
+		tmc_etr_disable_hw(drvdata);
+	}
 	/* Dissociate from monitored process. */
 	drvdata->pid = -1;
 	coresight_set_mode(csdev, CS_MODE_DISABLED);

-- 
2.34.1


