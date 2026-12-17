Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4C8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 06:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZR9NFFog;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hgeFXXni;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IoqUosWy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D44iqatTDd+q+Y6wZBxbky4gSPMYb/wI4cCFsL1bXFs=; b=ZR9NFFogdf2e0C
	rd7fjSbqJOBHbi1R49nr7UZa4iduV7lx1IJOrLtJ0BXOgE0wfu6AZCramJfdf//0QEwCIOlNoLRUr
	0Kmy18i/DqPF1ePx1UEI4ceW/tjoF4ycHb/I5q3Vz4hAkgGceWH/0XuQt3yTlgM9g3rwDOuW6Ifn/
	jmIcjz6cZkIP4GRgs3Gr0dgUsj4W2tfDpBvittuGexjo+8Gpiayf5P6Jpo2uVHb020Kf/diE2gV4J
	1llpVhAm3eWn+bc2h3oCIekn2ON8bENkDLCOIofzrWPPDGgXgGW5kMUpItFD7noS24MxPffQctn5f
	Tx9z4yh8EdtDVhudGoFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5RW-0000000FtQp-1E7B;
	Thu, 17 Dec 2026 06:58:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5RN-0000000FtNQ-12q5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 06:58:14 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bA5m1317971
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:58:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D44iqatTDd+q+Y6wZBxbky4gSPMYb/wI4cCFsL1bXFs=; b=hgeFXXnio1L58EaQ
	zCb9fkGS2v45JKlDtFBqoq25DtZd4zQYPK7b7349xGrZydfssi1n8gAHUjVo49dR
	Ws4Loe4E7WpVft4wYJlw1x46GlBOh6qT1/Q2/EFh2GAQoEB8oOfZ6iO8DGmmhU06
	YEugur0s6fzJcWstcQGRWWn/tlH4ksjChHBqUpzb+2hRWm93HuEDrKQ+Ky1xo1CP
	g11GjgWtw61WgQk6ysFTTGEcNHobTRxu5OZcES79jetcV8v0XBXMjgCejzBdYMWJ
	hRXbkLoKZ52fo2DOBDsmTvrbO4qnDK8Ef+dFZI/SVNwTdeAxq+QwVrluq4P1MTof
	AuQCww==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51chcgk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:58:12 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f5319947d3so7616465ad.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 22:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797490692; x=1798095492; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D44iqatTDd+q+Y6wZBxbky4gSPMYb/wI4cCFsL1bXFs=;
        b=IoqUosWyYAgWMOUNjqpjn+dhnqNmeIZFLOnjHU18YGbpSARtRZdfV/0Rcx5Ktoar+n
         ro4XSBM2eVLvOtk3Y5NuF0vsIe6wyfx5UTF/v/Prk8uBybJbJxL1XPy4TRBIn2oxtQNB
         DQCgfbvXmbAr66OPLDq4gDRWBg599fh2/Twf/fdePQje+hrC0r0yYc414AsHEblpV4XP
         +T5ddOV9P3oF4juMzN00pIFru0nSSZlnjC4iW1nl1OUYD1xYeUfRUSkUemJQ/Z0M2uyT
         gxqC/j10VydnEaRxhMNoQNoHVM8hY4cwP1bay/IhV0BXaezTS14rY37+HsqyT7tO5MmM
         i44g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490692; x=1798095492;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D44iqatTDd+q+Y6wZBxbky4gSPMYb/wI4cCFsL1bXFs=;
        b=Vr+MchzROasXzS9xEQGjDen+PrWC5cr0kQGgXroVWaI6WJSEI57jp0TBThTcYIru8C
         +V9eV8eHsTQpCf56OE2Z1ed+MK5QNTM1AabmTjatG/hLnV9ikDZXsGwp5A1ue86vOQOl
         nznIgcg8xY2ufU25gySU2hrwBrIIkp+Kp4z3ty6El4SRc74T2upSrr9W2DSB4u5eO4pk
         fcdA17T15jIPLN+NDKmxoBcB2kXXDVj5mB5fA4jFbXEmA21Cx+tj08XVlAw9mXtQkrNI
         uVwWZpcM5IzFZpYCTMrUkvuWvTefvqnJCvN19gSBfE1i0L+U9dGfjmd+vRww2EKbbHJy
         R2DQ==
X-Forwarded-Encrypted: i=1; AL+hErF5weCloBwxroMpZ8kYdgiqa0UnHWHBnifDcYFBIvEmeXlYwP4vWrj025TBOis5llpSl0Gjz0EPAYXX99SNedNJ@lists.infradead.org
X-Gm-Message-State: AB4q+uFCouO7Jol2HdNr+djddgulqe6xqc2MP+GuWcO9hYUOR1I2a0oP
	In4fhvQOqNP9cYIk0Mw1kplj/P6x3Zcdn4li2jeOvcySWusXCCZ44Gjc/FWJeoJaZhkgwYRJbPj
	twG4TTxu5qFz0KPFKBcyQqD+QvGpM7kJaaxJiXboIPcaHbwfslnAL88N3ZVx9f0IHzMAg9ap4vm
	8/Hw==
X-Gm-Gg: AZFdTZc0PPdGXwCH7ksbR4CSNCwZdJvuGgokB2zCanHjVqDNCvdPnOahDoIlHameP7V
	AL+oWAUG0NetQVXyB+636KaxcVhGw5pVNGTvINEefSoVE0bf71+wgfhRrw+1j8OKIc9cDmzBrBs
	sfc66mAZxF7JGrr3UzbIdiu7Jb6rPZRvwwpdA4zoP4AUHGwKBN2VIaarWWc0wddVicrgwI1I5Nh
	XVjKGgJzWnJr7xRnqxqW6DhAX1jEhXCJNPAzbVPpTAeAyzarH4w+/ss6z1+Wu1q/WBK0szY0zxa
	W0BTU/v47HxrM4VrLpwmDBzXdb6DHV7ffHc3MFZYFqub3GhnXnfyc/JK9fAk/3xIapP0dmObp1P
	GYtJr0URCEbmv9dmb9nWcwb9T2qXLXWel4ZqXiL35NAlFYdyUw/WWOUr4z0DOjidkRUipRbpcHY
	jod67WYT+qCZYFtS5PTOqj7I1szzY4Uy9pvpLGBBKoYJjERbMGGQ==
X-Received: by 2002:a17:90b:37c6:b0:3b9:6982:78d with SMTP id 98e67ed59e1d1-3b9702a1ed2mr659404a91.56.1797490691992;
        Wed, 16 Dec 2026 22:58:11 -0800 (PST)
X-Received: by 2002:a17:90b:37c6:b0:3b9:6982:78d with SMTP id 98e67ed59e1d1-3b9702a1ed2mr659390a91.56.1797490691500;
        Wed, 16 Dec 2026 22:58:11 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951dad0aesm4247988a91.2.2026.12.16.22.58.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:58:11 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:57:52 +0800
Subject: [PATCH 2/2] coresight: tmc-etf: Disable the sink when a sysfs read
 is in progress
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-fix-tmc-random-crash-issue-v1-2-72d43527fa98@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797490680; l=2891;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=5UUFlZ1C+xXZpkGP+pb7Ec2L7ufKt1NtYx4ajJMulOY=;
 b=d3A1ip2ibKtV2LIlAMR0haVOVDbpAk4gTg0LH8oulgJclfCg9fQMZdjvGVEmWMs1So7mPQcf8
 80XWJG987AnCXg/aDVnAJ34m6spm7hGoSJoFJH1IJEogp5w7zokjC5n
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX6ytr6mnHVgv6
 rfKQxbp1CuJSqlfx/o9ZxYetu4NUrfGDkQcZmuhRLX+coxw+ckMlXc120f9bE6uB1RE9710MqWu
 LZzZ9ar5L84Y8G/2OnPT7vXObSwmKXw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX11KdZY1CiLz2
 9/5VErDSLbE/RAdTRrkviDqReC0ZxWjljJUBBqX3CJ5GwmNVvpeCuSxHlpWjoTf77U3Ix+/uCpU
 D0M/itwNVmHLtzdWp13OEj2eUkRoiOR6pAsA3XILUaJPBkUSQCtxOYZL/JTccJg7LXC2yWOZjv7
 VtAIoH2gbofIRMFh3Gk4NxLuvxZgQ/P+ID/yeTvJaOZMnutND1mccJWjRFJ3kYV6pgZGUhZxNFh
 zIj4bqJYlL9drUHu8B5HwUkeCoWGHJ3cZD84s38JzmGbgYIrqROM0608YboJgxTsOVLNGaR0xv4
 d/S1rjXb+1qM6p7/5QulI81NLf9FGTNICvA2koQfLA83EBIag7fj814lG8IaqVCYYh/2of0etSX
 WbFIOGdk4v7MLAUyxojPI0OgA4BxufqgLJnaiGeZ56oiF0VHqJcYsZBVSI+sjfRXXTLqLQ16UPW
 +Q+UgXyhd9a4vqg2qcA==
X-Proofpoint-ORIG-GUID: 8z6StvdJA6LFfR2lzQT7vviLyG7bglbx
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b238804 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=PowdoLhcjn69gdlJ:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=sfEtovka3xb66hLfISwA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: 8z6StvdJA6LFfR2lzQT7vviLyG7bglbx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_225813_298995_4BBBFD95 
X-CRM114-Status: GOOD (  20.18  )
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

A sysfs read of the ETB/ETF stops the TMC and copies its trace data when
the sink is enabled in sysfs mode, and restarts the TMC when the read
file is closed. If the trace path is disabled while the read file is
open, tmc_disable_etf_sink() returns -EBUSY and leaves the sink enabled
in sysfs mode. coresight_disable_path() ignores the error, and the path
drops its runtime PM reference on the TMC anyway. Closing the read file
then reads TMC_MODE and restarts a TMC whose clocks may be off, under
the spinlock with interrupts disabled. The same sequence on the ETR
takes a synchronous external abort and the system is reset; on the
ETB/ETF it was found by code inspection.

Disable the sink while a read is in progress as well. The read has
already stopped the TMC and copied the trace data it is reading, so only
release the claim there, and leave the data to the read. When the read
file is closed, the sink is seen as disabled and the buffer is freed
instead of the TMC being restarted.

Fixes: 6c6ed1e244c0 ("coresight: tmc: splitting driver in ETB/ETF and ETR components")
Cc: stable@vger.kernel.org
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etf.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etf.c b/drivers/hwtracing/coresight/coresight-tmc-etf.c
index 8882b1c4cdc0..8bb74a6aa76d 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etf.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etf.c
@@ -337,11 +337,6 @@ static int tmc_disable_etf_sink(struct coresight_device *csdev)
 
 	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
 
-	if (drvdata->reading) {
-		raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
-		return -EBUSY;
-	}
-
 	csdev->refcnt--;
 	if (csdev->refcnt) {
 		raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
@@ -350,7 +345,18 @@ static int tmc_disable_etf_sink(struct coresight_device *csdev)
 
 	/* Complain if we (somehow) got out of sync */
 	WARN_ON_ONCE(coresight_get_mode(csdev) == CS_MODE_DISABLED);
-	tmc_etb_disable_hw(drvdata);
+	/*
+	 * A sysfs read session has already stopped the TMC and copied its
+	 * trace data to drvdata->buf, which it may still be reading: only
+	 * release the claim then, stopping the TMC again would copy the data
+	 * under the reader. The sink is disabled while it's read too, as the
+	 * path drops its runtime PM reference on the TMC, and the session
+	 * frees the buffer when it ends instead of restarting the TMC.
+	 */
+	if (drvdata->reading && coresight_get_mode(csdev) == CS_MODE_SYSFS)
+		coresight_disclaim_device(drvdata->csdev);
+	else
+		tmc_etb_disable_hw(drvdata);
 	/* Dissociate from monitored process. */
 	drvdata->pid = -1;
 	coresight_set_mode(csdev, CS_MODE_DISABLED);

-- 
2.34.1


