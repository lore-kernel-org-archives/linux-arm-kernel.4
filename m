Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213B8606A321
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 10:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BGuhQWLn;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ud7ZwVcF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RUTOl9L/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rhgWctQ6H0z0e12XuMtgWc4a458YdhWkQ2ZffG3sCVs=; b=BGuhQWLn0F1v1xSnpOcHfJK7MP
	zTjOAP3j5Z63W9zfX0FEsiS5bRhv6123lYo9yDjFWDsWORf7JHXG60Ws7aIgG+r+ef2w4bXDLYU8p
	UmBABQ0uZa4CWRVQjcDsuzG2hrwMVjCWF1ee4fBPvFYuGiPUG7N8/Vppr1VJzo3cUzQGseO0tWfBE
	yLpxYudjih6MLpjEJv/G0kLYcgnk77Co2436iTQ1z0Wkso8kIAR/Wrood0S//r538bLN8xD8AtAxe
	60qE4vULwMpGVaqyka4NLFG+LzmXBklXQA/9/zbw82EyuFgGaPrHkhzqAXOS565Z7YS0X3YtvzU71
	Sb3cPqSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfr6-0000000Erjp-09Jk;
	Thu, 24 Dec 2026 10:15:28 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfr3-0000000ErjT-2Tti
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 10:15:26 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93NkD1000144
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 10:15:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=rhgWctQ6H0z0e12XuMtgWc4a458YdhWkQ2Z
	ffG3sCVs=; b=Ud7ZwVcFvemf5LJptqDoxJBSEszj3NU+rclrjCkt+Lv4+gFBi6A
	C4LWrGpBgMQRRjwaNhF3MkjJY8eoxHSvWYio074WEtHV2c7cJGDpUrD8MfDZnRI8
	G++ilLlNjWuU/ykVyvSNcWom0lzPQ8Lu5Nb0hKQvT5uQpsZDb4fA1XDym/zy0WjY
	cCwyWnZFmuA5LnE7ohB5eJLPWXAV0FReTRhfaIQmksLPv9LFfug8jM/vRs/leApv
	McdQeulH2yVw83IjkakmhOW2g3z+NgYNEeDbOoSpUY0/YkZgXujVzL2En9T8BAsm
	rtTatElBg9kgc9TUF0IQ43JviIVNzg/Ocaw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamtd57-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 10:15:24 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f4d184de76so24770315ad.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 02:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798107323; x=1798712123; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rhgWctQ6H0z0e12XuMtgWc4a458YdhWkQ2ZffG3sCVs=;
        b=RUTOl9L/mZOvfzcWaedQ2qj+sVT1pYAnUTxVbAVBZiMihH1Qz7CphKY8x/K0sUKmnn
         OuCmfoxvXNd2Kzr9BEuVU687d1sYp0lyY+4Vce6uqT0Y+sdgRU2B/5bFULGV5X47nPzG
         ANJS3nVg7tkQHwTHAex3AaREMNZQth4MDXSrOWzNuXRMAqi1UUQbEfRqf7lZvoVF4Ek8
         v6PS4oHt/xt+N2fmXyk1/Eg52En1ZnQV8NS4AvZHJW4C+7mwa+u3r79SomaZVt23UpCV
         7l3Ma8ACgxSSZJM5xYgOFtFDZxH7zvqi+pg2nHmU1CgDVImpEv432o1fL6IGhWRZv0yw
         hxYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107323; x=1798712123;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rhgWctQ6H0z0e12XuMtgWc4a458YdhWkQ2ZffG3sCVs=;
        b=1rS3G/UPjyjQ+7dINuVCz6r5G9H7TvDLnIglvNWX+c5yzH9F0T9XL8vRWGR202Xqvn
         Ca7Q48CnFQftHT9CqJN5ZTNeisJCZ2qPVU9rQq67hgdBKFgVbTGS4LnkgrjdZpOrhp8t
         O8cG4rlEFcn22FR0JhJcx65V39VORRvEzFKeLuBW0m5D6mtCLuiz/v2fAnQ03Oi74VLI
         /wwuzIPWFqWxRbZC+sdm+AluxvxIvqJBw92qlTpYks1cRud1Bl+EIvXnLCnJ0qre8o26
         15wV5dmT+tt23ZDT31VK9KMmiUgJI4U/+gFYJVut/Cunwm/v7fHn7dguAVgUyvvw7PBz
         6Aaw==
X-Forwarded-Encrypted: i=1; AL+hErFCP5WUfeqaVK82r+zkZOC4i9YEjuJXHT4gz+ug8napqWMAUINKNfSzJxNiW+Nh890aFE436elWL0G+PeGygHSf@lists.infradead.org
X-Gm-Message-State: AB4q+uHsrk83VU1kRhDEjECgc98QS8sdAk99Sed3113K71eUp+yxcjiQ
	IBU6kTIvni/nFplK/8/FRz3j6Wc0EWIzI3fZAEo2lzjbkLEGROrq+zE1czXPS0wJwsZUR45nyw+
	GvcaYPQ6Y0utvVM/LFuRYklWX5uOmEYg87KJ6z4DxhLB5hMdlR9nEKAGCfQkE0FXz3kSY/U6jT3
	AS6g==
X-Gm-Gg: AZFdTZdwh7iaT7YoRaI5V9bdwxZ7tFGuQ/fPDcj2nBjN+UOflQJb6ZAMUFMZGLc03H/
	ybCGZGkXCR9THYgHzQCvHZbE1enQP45CmMcszIY16RP0GoX6vT6e4fV7nGvt3nu5fbd+UoCHj1o
	gqcepo0HwTuGwhOgkuLLwahSJo0VHsnjSgBhm6hT0wDMCWVh0S/BCPwX88UHqBZQ1JMNAeS0vBf
	SH8tmCUXuAXQMsWCaDQUTgtexFI0vZh/yTUiFX6WJxI5MzHEsBylG0MP8+dmABB1vLXM795n88K
	mnTDRwFBA/VTTx+FCZpFL480Hn29Q9g8pjhI+hXzBCmVyp7ZDpG+BTDI/2nYJ4TWNXyJvnV6RkL
	xSn0+hxZ0X7fq5HPtTljl6FLCOpRfB9XYZEwRs7UDKcj/hyekkb4BcTrDBskKrEwL1riEh7JNQl
	ZrnBI=
X-Received: by 2002:a17:902:db07:b0:2f7:2f2e:4280 with SMTP id d9443c01a7336-2f7723d8ff1mr66080035ad.56.1798107323120;
        Thu, 24 Dec 2026 02:15:23 -0800 (PST)
X-Received: by 2002:a17:902:db07:b0:2f7:2f2e:4280 with SMTP id d9443c01a7336-2f7723d8ff1mr66079725ad.56.1798107322571;
        Thu, 24 Dec 2026 02:15:22 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm105993755ad.49.2026.12.24.02.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:15:22 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, bigeasy@linutronix.de,
        rostedt@goodmis.org, clrkwllms@kernel.org, jenswi@kernel.org,
        sumit.garg@oss.qualcomm.com, justin.chen@broadcom.com,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/3] firmware: arm: scmi: Fix Raw mode channel lock release on PREEMPT_RT
Date: Thu, 24 Dec 2026 18:15:05 +0800
Message-ID: <20261224101510.787235-1-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX/HaRCFcLTgeh
 pTSnZjLnj3jESdQKAQmhi51UQHwvGlF/ke3mRUBpazncUAzFWZ4mp+/qEPttX8gskXTEeADh7jD
 EO0JkiwaiCMx92WuEdhlaYr/zgJmcW4=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2cf0bc cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=Rrgid8c2OMFFLz05GL4A:9
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: naFIfTOr2axcPQ8v0FlCva0N38XyAByR
X-Proofpoint-ORIG-GUID: naFIfTOr2axcPQ8v0FlCva0N38XyAByR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfXxQX+dHu/Zx+E
 0N+jd3UQcoaN9kTuuUMlemNF1QsFSAVZn0LGMVxXUXDSlUZHgvBck9KA7PuwXaK/i5avIrYX4l9
 lza7q9Y1CfWrt/5TxncU0J+Xx5wgL8qXFMXzHN9WDvSIfozQ1x5kzdsw6pi8JtCE5+hDJH6kMjB
 6Ko2sLuZGZDVMZpSyqGd/7akFhDhPPterqHSvB8/O37IP0QGyfUQHMD4oc1QEWQ1ROxKupdMrfa
 /PnwOCe66ATzkmtficvxtqsv/lx5+8CaKikbefg6c47KZ1Cy+4Jtys5SwHdwLR0FAsrDfnc71fb
 EIaG5LqoKjeNtw0X4oa+Y0jX/oGmZFK9r8sFdehi5bctiiQB5zEiGRqF9JZ7RaeRy8IW58adcfc
 Tm61Vb3ctWL+RfpSSMpr/PYxEupVaF8brhBGqLQm2nAc+A/gMCAHineueeNCzff8nyOnFlFmzav
 Pmg3VRy5jbs5Utyi4eA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1011 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_021525_745566_A31CCF67 
X-CRM114-Status: GOOD (  19.10  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The mailbox, OP-TEE and (non-atomic) SMC transports all take a channel
lock in .send_message() and release it in .mark_txdone(), and all use a
mutex for it. That is fine on the regular path, where both calls are made
by the task doing the transfer. SCMI Raw mode, however, calls
.mark_txdone() from its deferred worker, scmi_xfer_raw_worker(), so the
mutex is released by a task that does not own it.

On PREEMPT_RT this is a real hang: when one task writes two Raw messages
back to back, before the worker has released the lock taken for the
first one, the second .send_message() blocks on an rtmutex that the same
task still owns, the rtmutex code prints "rtmutex deadlock detected" and
the task never returns. On a Qualcomm Hamoa (x1e80100) board with the
mailbox transport (CONFIG_ARM_SCMI_RAW_MODE_SUPPORT_COEX=y) two BASE
PROTOCOL_VERSION commands written back to back from one task are enough:

  ( exec 3<>/sys/kernel/debug/scmi/0/raw/message
    printf '\000\100\000\000' >&3; printf '\000\100\004\000' >&3 ) &

The subshell is left in rt_mutex_schedule with the WARN shown in patch 1.
The commands never read the replies, so after a few runs Raw mode also
logs "RAW[0] - Buffers exhausted. Dropping report."; that is expected and
unrelated.

Without PREEMPT_RT the same sequence does not hang, but the release by
the worker is still wrong, and CONFIG_DEBUG_MUTEXES reports it (also
shown in patch 1).

This series takes the smallest route: one patch per transport, replacing
the mutex with a binary semaphore, which may be released from another
context. The cost is that the lock is no longer tracked by lockdep and
gets no priority inheritance on PREEMPT_RT; on the Raw path the lock is
not released by its owner anyway, so PI could not work there. The PCC and
virtio transports hold no lock across .send_message() and .mark_txdone()
and are not affected.

This is sent as RFC because the root cause is arguably in Raw mode: its
.mark_txdone() call from another task breaks an assumption that three
transports make. An alternative would be to keep send, wait and
.mark_txdone() of a Raw transfer in the same task (for instance by moving
the send into the worker), which would leave the transports alone but
changes how Raw mode reports send errors. Feedback on which way is
preferred is welcome; I can respin either way.

Tested on a Qualcomm Hamoa IoT EVK with the mailbox transport and Raw
mode with COEX, on PREEMPT_RT unless noted:
- next-20261221 without this series: the two writes above hang at the
  first try ("rtmutex deadlock detected", trace in patch 1, untainted
  kernel);
- next-20261221 with this series: the two writes 20 times in a row
  complete, nothing left blocked, no WARN; SCMI cpufreq keeps working;
- next-20261221 without PREEMPT_RT, CONFIG_DEBUG_MUTEXES=y: without this
  series the two writes 20 times do not hang, but the first release in
  mailbox_mark_txdone() from scmi_xfer_raw_worker() triggers
  DEBUG_LOCKS_WARN_ON(__owner_task(owner) != get_current()); with this
  series there is no warning;
- the same three changes on a v7.0 based PREEMPT_RT kernel (before the
  arm/ directory move): without them the two writes hang on 5 out of 5
  boots, and a loop that opens, writes, reads and closes the Raw message
  file per message hits it within its first 100 messages; with them the
  two writes 20 times, the loop for 10000 and 100000 messages, and 200
  bursts of four vendor protocol messages after each of three boots
  complete, cpufreq and the downstream memlat devfreq driver keep
  working, and a 2 minute cyclictest run under CPU and GPU load that sets
  a DDR floor through Raw mode passes.

Build tested on next-20261221: arm64, W=1, mailbox, SMC with atomic mode
off, OP-TEE as a module. Not tested on OP-TEE or SMC hardware.

Xin Liu (3):
  firmware: arm: scmi: mailbox: Use a semaphore for chan_lock
  firmware: arm: scmi: optee: Use a semaphore for the channel lock
  firmware: arm: scmi: smc: Use a semaphore for shmem_lock

 drivers/firmware/arm/scmi/transports/mailbox.c | 16 ++++++++++------
 drivers/firmware/arm/scmi/transports/optee.c   | 16 ++++++++++------
 drivers/firmware/arm/scmi/transports/smc.c     | 15 +++++++++------
 3 files changed, 29 insertions(+), 18 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.43.0


