Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C40A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 06:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H8m5i+9S;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EsFreyCD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a6Y60hfd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jUg9AhxAokoMOHTOAkufpS671lrZvbG1vqmnIdo06HY=; b=H8m5i+9SVeicoti/trrv+o1BrG
	lJRoQyJxPlgi52yGeZkkRqi91mhNg8HbJvYmkV2lg2zY1KliyEfAl8Iodx9qCaOSvKWuld7zdvsUS
	DXvwIQjdnG6toCSL4TKgDlBifjCaCH4CCuzJBfsmlPrpbdx3I0SECSGO7dwm5lsrp/12y81kcMxAX
	ZDibpijYZzreE5PMjXc866yt7NpwqVP288oyWiiV+ck5ol1SVv+bOeBPUix6ogjIgVmvMui/v0qsr
	zmji4Av8+c/RIRvB2PO8n9S++fk/awoUAkjSCBZSVVpKGbcdslPqTtmeeUWmDRbN0Iw2rX5uT1Zyw
	o2DLrBiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5RI-0000000FtMG-43dO;
	Thu, 17 Dec 2026 06:58:08 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5RG-0000000FtLo-3eN5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 06:58:08 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bm9u1850812
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:58:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=jUg9AhxAokoMOHTOAkufpS
	671lrZvbG1vqmnIdo06HY=; b=EsFreyCDw3hbPjnyCnm1y/pl+U9mNgKiDEhcRL
	ZTvfTbiMB5roX2B96sHSZY5/mtUO14IRfaXmazpFs6F6kQwXtUoikRpHTtxeE0Ij
	+pb0p9pEd8xi7YUq+WAqotQGB1VX5nrKYfqYe5xqoUvTXnry+fu6iN/C6bF+nbtY
	XZ9uwtXyw0hCVwLcseytUd6FlG2/e7uLFdFnmYp4J2f9gtReCcVba5t4F0B/f0Vx
	IgR4Z6B8sn+whRo9kLp+99IzVSvnQbxjjmJbvpizShej19z3hakFhjmAiUILgm8O
	l0er8tnCTWQgmDuSC3GtRnfk2xwHs81UpzMDGhi/TByn3z+g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxk0mr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:58:05 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b959e3574aso371104a91.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 22:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797490685; x=1798095485; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jUg9AhxAokoMOHTOAkufpS671lrZvbG1vqmnIdo06HY=;
        b=a6Y60hfdJSDTrRldOajKrkkoSCVzORGUWj1ZuOv43Kc7iGgBggTr+yFm0fqJsBc7Hj
         0JSguOwmDdURcf2E7sLQVd/+35BMO3s0W1E98DloRgXIYeDlST5Vv1VATv66t22ZL7k7
         rRzHxnuhtUYNVHvcouC5hREp+fuRBHtwrnu6rDoo2Ut6d0J4/1flJO14bQiyMjuuCjMy
         u+Uh/TR6Tej8gCQVFKg7KTqpPHODUNRNN3bqkx7gNnzo6p72YPhHyzdhMaY1P1gQFawU
         s05rY3uMNXpj35CHvSjt84EIzv9jYt9kQWtbWCMntqRDC3ou5SHxP0WFeq0/JVRbkb6L
         X6Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490685; x=1798095485;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jUg9AhxAokoMOHTOAkufpS671lrZvbG1vqmnIdo06HY=;
        b=LwxycnMRNp8W6I7KiXDTFFffXG7wW4XKARqbg6bqkLMPeUHtDV6EFDjAC7kGH3oHej
         rw5maLUSZ/h636pxqC/oH+/ymtMItztmMq9yR/Qp32xpjYjbJEK6l/WZ4kDfnUxfNT8Q
         WQzlEWwG6g2cwY3Nyn8VgY6aylVRKwCbGE6x4zomvcmT0uUslBTGk1RKeiLX3nv2REBL
         L4RfkffgUKydg5EXBfMtmDHlHhvC+VezHbYCBzrAnkcA2tYVX2bu/6CcgdnZmkkflJ2e
         iQkmIF5AgV99zYXKntC9QvRnikunBYPihBTNH5+9kP3G4QLqZAlAzTQVxQs4OdiJp3Ir
         8Mdg==
X-Forwarded-Encrypted: i=1; AL+hErEtGXaC36WLRPtwx51HTzvmexjYmhUkatsMjcw52RKYpcyaJNhfiTprqcd1PhM3nRS5whFm37T8CfFx0KXXitti@lists.infradead.org
X-Gm-Message-State: AB4q+uHBb2aXAPjpTpMDaYRyNILdnRnhVFGk4mFqpoy660kmOPm1kgGn
	9dg2bjH0vUiV74Ryo7wd6M7OMSuWY3Xph13YUkCR26uSazVzxGIsaTSATqFMdS0tErsn3+15S2v
	DL14CBekmS0U2Usq98djHUG+jku85lh/AujtAwW6GXMtJF9a7WDLeOpEtx1HesBtHVWx/KjPLk0
	A5og==
X-Gm-Gg: AZFdTZdTDmEzgQ8M6fhMtpw5EBHDKqi6yvAeCxihGXCLq9BXj/wd1r6S4IxgPISdWrn
	BLUjCIkDATXa8Pn67aH309WroUJY0vZZZ2nDdQ/GPMn78joizrWBJKegEdwxQ8laKilo3KlOpvB
	t8kfoWX99Go6jDc4TMi9NH/SbcOQPfGrNX5ygkBlV8ZalIu9sweGywxzzzUtv1mky9dL1gvH6ot
	kClklCV7AHATuAvPWrofitUs6d4oY0yoBgFAjcmkG19zPnzXqtAUCGiKR+YeTvyEOOHVzsgGhRQ
	fVjw849k9pleGklkoxG/z2cCnEvY9d60Fk5ahDwbsvYSDG9w3HTSCEKwXLo/zxGxwyJ9Vyk3Lm+
	b5Ko7srtpQx2yGgnYB6+Z5CLO7CLX2q4dMvzRcDTp2RDbyZNTC/esRoMH5JPu5betF6M2DlsvTF
	ZdQnHcOifQLSqy8StA4s3INBoK347GDd5gR8jNST7GViWb6IEpRg==
X-Received: by 2002:a17:90b:1d0b:b0:3b5:dd3e:91cd with SMTP id 98e67ed59e1d1-3b9701a5bdemr648129a91.41.1797490684792;
        Wed, 16 Dec 2026 22:58:04 -0800 (PST)
X-Received: by 2002:a17:90b:1d0b:b0:3b5:dd3e:91cd with SMTP id 98e67ed59e1d1-3b9701a5bdemr648104a91.41.1797490684209;
        Wed, 16 Dec 2026 22:58:04 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951dad0aesm4247988a91.2.2026.12.16.22.58.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:58:03 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Subject: [PATCH 0/2] coresight: tmc: Disable the sink when a sysfs read is
 in progress
Date: Thu, 17 Dec 2026 14:57:50 +0800
Message-Id: <20261217-fix-tmc-random-crash-issue-v1-0-72d43527fa98@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAO+HI2sC/x3MQQqDQAxA0atI1gaaKVXqVcTFNJPWLBwlUSmId
 3dw+eDzD3AxFYeuOsBkV9c5F1BdAY8x/wQ1FUN4hIYCtfjVP64To8Wc5gnZoo+o7psg06d5t0I
 vTk8og8Wk1Pe8H87zAgE3tCtsAAAA
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        Jie Gan <jie.gan@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797490680; l=2903;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=S1IRqFYi8bkb0Jk4aitUuWDDiiuXmlJeO2uxebTh04o=;
 b=tU49279NIWAEFi0KfxQNWfAHNtRFkffsIfWg2++FZy5DRXMomfG4GSgl0bA+RxjzEo7i3niA+
 O+Mx8LzcCGMAVqNK9ZDQwWrec34EMXJQHfVPtu2euxF9OtRBxllNdlZ
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: zGiSgCmPDU81EtLRVqz-u2nG8ji0EUA8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfXzGdwqricAl7n
 9qTI/sFTT/BN7T1R/CeJz1noGpfhQj5lVC+lXp37nO3tTxL6oTuaGatjsY20Zc8DmzyE900dcjE
 0QP2jxTXnSZXbOzuMNBj1FfZTvJCyUQ=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b2387fd cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=PowdoLhcjn69gdlJ:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=aV_NvrZm8lc4IsFbhfcA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX5la70QxGADXx
 i6CIVG0FKOnP+/895ttdM4+G2v4vXMdvXDF+Iw3wfEYsPQT7MBEwRmwIYuq85TGEuilz2zUAQ+o
 HustATuqF4HelMmh2zbnqaJK50tHPf0nX6D3bfboniqJTp+3Au0mKXzfQnzWijK/TH9uoRkJq3q
 F4rsl/Ixh+kvPHFH9IlvEdxgAD/rDZvWfjIVSx4wuPvPbHYXBsPwqTLWtC0F3vRcid7xA3vkILu
 VoBSS+5BojvJKvOtvcjAiFyMGsDshuA78ZW2NLjdsXfMyMf4pKmw6avlKDPeahjeAA/RrGfZaLp
 0LLDxBadc/7lvC7jH6087O4WZS+VkBGWgjv9eTIJB0KDKg+/sMGqT0da45bApplYGOQz9hjmz8R
 6iYqJFd4In64AXPU0nQTglo94jM0GZH13Y6BY+EsnrIAL7JkNKACECU1rM5M+gPNIPO1cDj+lrz
 +/EineMUkDwY5b+r/QQ==
X-Proofpoint-ORIG-GUID: zGiSgCmPDU81EtLRVqz-u2nG8ji0EUA8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_225806_920535_DD63FBFC 
X-CRM114-Status: GOOD (  18.86  )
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

The system reset while a stress test of the CTCU byte-cntr series [1]
read /dev/tmc_etr0 and started and stopped the trace in parallel. The
dump of the reset showed a synchronous external abort on the TMC_STS
read of tmc_wait_for_tmcready(), taken with the TMC spinlock held and
interrupts disabled, on the close() of a sysfs read of the ETR:

  coresight_timeout_action+0x58
  coresight_timeout+0x14
  tmc_wait_for_tmcready
  __tmc_etr_enable_hw
  tmc_read_unprepare_etr
  tmc_release
  __fput
  __arm64_sys_close

The ETR was left in sysfs mode with a refcount of 1, although its trace
path had been disabled. It doesn't depend on the byte-cntr series, the
read was a generic sysfs read.

A sysfs read of a running trace stops the TMC when the read file is
opened, and restarts it when the file is closed if the sink is still
enabled in sysfs mode. When the trace path is disabled while the read
file is open, the TMC sink disable returns -EBUSY and leaves the sink
enabled in sysfs mode, but coresight_disable_path() ignores the error
and the path drops its runtime PM reference on the TMC anyway. Closing
the read file then accesses the registers of a TMC whose clocks may be
off. The sequence is:

  echo 1 > /sys/bus/coresight/devices/tmc_etr0/enable_sink
  echo 1 > /sys/bus/coresight/devices/etm3/enable_source
  sleep 30 < /dev/tmc_etr0 &
  echo 0 > /sys/bus/coresight/devices/etm3/enable_source
  sleep 2
  kill %1

The early return also skips the refcount decrement of the ETR sink, so
a perf session disabling the sink while a sysfs read file is open
leaves the ETR in perf mode, and it can't be enabled in sysfs mode
anymore.

The patches disable the sink while a read is in progress as well. In
sysfs mode the read has already stopped the TMC and synced or copied
its trace data, so only the claim (and the etr_buf of the ETR) is
released, and the trace data is left to the read. When the read file
is closed, the sink is seen as disabled and the buffer is freed instead
of the TMC being restarted.

Patch 1 fixes the ETR, where the reset was observed. Patch 2 fixes the
same defect in the ETB/ETF, found by code inspection.

[1] https://lore.kernel.org/r/20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
Jie Gan (2):
      coresight: tmc-etr: Disable the sink when a sysfs read is in progress
      coresight: tmc-etf: Disable the sink when a sysfs read is in progress

 drivers/hwtracing/coresight/coresight-tmc-etf.c | 18 ++++++++++++------
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 21 +++++++++++++++------
 2 files changed, 27 insertions(+), 12 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-fix-tmc-random-crash-issue-c1b697e15cd3

Best regards,
-- 
Jie Gan <jie.gan@oss.qualcomm.com>


