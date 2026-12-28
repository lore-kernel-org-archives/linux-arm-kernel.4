Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F8D9606A686
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 07:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bpZ3K0U5;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EOi+6qge;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=USIaTxSR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pwoFrLUm9nhB/hxM91iuWBTHkHoTD4LwOBDHhhRxq8U=; b=bpZ3K0U5OCHVdK3FFZs6t/ZUmO
	oF4MoEShY23QBYZP/jrJ9HRasSOuKYW2lfPioxeMbr+2pKvgNfnlKuT9cViNLSRq04ws5Ug3yjz01
	qErbGsaU+a1OxmITdq1pdkAaYCoCw50NvAmLft+u3UZViTzaHjZjZSzy4cvEA+du5lTpHG+lXNRI+
	l7hOvVNQevG2Y3Ug0V+xKBKsoTlrEuVUOpfmO0dRxQTaquNTWFKi/t4XcwrAhhpwKiK4wLQzoIWHy
	xpvZQkM6DBgFD0l5iMk1O/QoXC2yR4zwOSnxw9+Uc076ElK4Jw+HT6xl3QJ+ZRlj4dVEqo8ZamNau
	WXhl1NGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5W2-00000001nHb-4B5I;
	Mon, 28 Dec 2026 07:51:34 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5W0-00000001nGy-1p32
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 07:51:33 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pIaT2618363
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 07:51:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=pwoFrLUm9nhB/hxM91iuWBTHkHoTD4LwOBD
	HhhRxq8U=; b=EOi+6qgehuGExjP8fUzDhx0eT+1EctzJxjs/UQHJ4D28KequdjW
	68jwIWVRXaYDyh163nL5WVoZ1ye9fCRMqOLebQ4wn0nFkyyv5qH/KVPEbb/u53ur
	MJTZ6VP61D99xLAac7G8i5PJEFdjZaoFMdveZGsSfWV6/Ut21Z1m7CkO6YzmcnHC
	xAtM58on6tlwoLpH8iCpoYCTzw5uwr+9DtwoctxI8tyj2dtappk8Jp0EOkYFApqK
	UU35tTkW3N7cyGz0ccmHD+9rEuR+IvhT95LQAyijkSzZyjfidgTddF5PUnqUvi4W
	l9v35KFnpAA0vsaWnM/t8tRsdkt7pF6Kxbg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0vcpy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 07:51:31 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so4444047a91.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 23:51:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798444291; x=1799049091; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pwoFrLUm9nhB/hxM91iuWBTHkHoTD4LwOBDHhhRxq8U=;
        b=USIaTxSRbcxtN9J6w7N7oF0tkHaw+4Ff+pFabD8LHhtINMc3VRcTxudXPmmU9dWE0B
         sQgm4iXq4sC0yZXXDuLFepGunE8IjeyuC7X7ZsfjHFgg64UXnKulQmHncoG048uAAyHS
         C6PxRqpTLQ01sSmT+zt2NQJ1/JL1mPS8oEun3DA+k2QBlVyGJnkd6IeVicNCjNUf0ygz
         XJGAhAvCr/ek+MKv9uT1wUoK+mynRNWPTwBCvPhUzsqjdNNYGQe2yIsI1msZT66Zohs6
         K9cmNkipeo0Vugv+Qsk6ZOKNLTTOQSb4vvoVm8qklnFpKvfa+w2w65Xx63zNIw6SzbIn
         /oLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444291; x=1799049091;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pwoFrLUm9nhB/hxM91iuWBTHkHoTD4LwOBDHhhRxq8U=;
        b=Ba4KRn+hOqId7GxrZ8Eqrz+rWjsNulqWx6eWH7p9tndC2gUrK0vRjfyZusKr73s1fr
         5Ol4XWG9ZA9O7EFHN7Ans5v0DLjqWKuDiwstD1y8/71kWXQwmhw7D4jiQCE6wLo8GWH6
         TGYvb1L6h3PVCiDkxzqRjQVC8SN2pQ3E563+LsM5WOtxYP4uHHuu80wa/x8CEUnhoFeE
         vvXPnRWCajPBqgrvN//2plkXP67NNr7RjH/L2b2u9q+QARPuJcKsKEkEnd7gbjnclIh9
         c8L/lQNA+vWNnJtmp2uCaL8l+W8ZlNS/cRA8zzLwP4sHQDSitGcX37c7OqZ1nW8NyVgT
         6uNQ==
X-Forwarded-Encrypted: i=1; AL+hErEyMVMCVHNoakVa9taOooKUATQkfOunflH6sfq1691UVA7M7ZxIQ4U0QX7B+mlgEDT51hAFzWxF/Mfk4RNl+loj@lists.infradead.org
X-Gm-Message-State: AB4q+uEa0fj7NUix4LmbUQJ7Wfcbtx9PB7fxBc6w2+hAYT5nRmEHZCBT
	czWxpMxFdizodrmKNkcG4Bd0mRsQdvBu/CjVyHLf7CIZTHuVuvuHysW+WzkYWr9oXXsBHvJgk4S
	pHogw1/GbONnm/EvR8syGtkcklvyUmL3h02ZB0bDkpqfrtyhaTrRvgiNGicxyeEMHbyRQxe/yKJ
	M0Bw==
X-Gm-Gg: AZFdTZeQWFm3dGQQNJbYa1z7dZ13j+A4dOUHUd0rLEt8a9R39YeEJNY48kFuvJEjfaO
	PMuigAso0HUCamTv7PUS40hcZr/zAY0aEE0LbXZz2GUrmMimqknpFRLfojrbK5BXaRgeYQ1w+Lg
	fJ9dvSYQSjf67lcFBP/NVuYPewh3x8z/zfSF+JoZUP03q0JO14LbXcgVVGSp4aYI2xz0L3GfunZ
	8XVKuDa0p/z2D1uP4hIXWXcBaTvV0OHO3bbnT/JG1y3e0Q97sTPP5bx4D12OMBUmBBp5tGAbKDq
	PL3un/Jqh0WH46XHwaiovCYP/qJUdcbHxy1pgjSokN4CdgsmyYSm8tiUgRTCKCVTKIGPnosJo3U
	cpeWsY/WNvqDstQI7au4RXx6ky+VnHFBoTALaHswY8GC9OUtA2OHcYHswd2pujIOIK/vhR1X6Vz
	HoL1I=
X-Received: by 2002:a17:90b:48d0:b0:3b9:bf02:3369 with SMTP id 98e67ed59e1d1-3bbbb46f5f6mr12134125a91.30.1798444290546;
        Sun, 27 Dec 2026 23:51:30 -0800 (PST)
X-Received: by 2002:a17:90b:48d0:b0:3b9:bf02:3369 with SMTP id 98e67ed59e1d1-3bbbb46f5f6mr12134109a91.30.1798444290030;
        Sun, 27 Dec 2026 23:51:30 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm45426172a91.10.2026.12.27.23.51.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:51:29 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: [PATCH v2 0/4] firmware: arm: scmi: Fix Raw mode channel lock release on PREEMPT_RT
Date: Mon, 28 Dec 2026 15:51:12 +0800
Message-ID: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b321503 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=xMbRct2yWI54knKK2E8A:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX2RepR8OHTB8S
 aILY2EvF6czWa/GjG/zlvLX1Eac3hETf6aHYRyGnyfn29RmrMTH4lDX9BjYGCNLt2+MjFY2GmgC
 kr6XwRwJYI4qww57OynuifjRiq1sx0JmfC+SOCGRoTj0103g8jrrCWZbvLP4BAwHSEmntCXetSc
 /3yV3CHzpOE6vZW0rv2ZT9IiaKAx7CECPJYG8g0hQOhNPS0kvdMG4XwJnFc1IvwZdakz2aEIoTe
 6McBEo5pSbk3DUh2lCOeIhyUwj5pam2lDGpWGg9Fz1C9sWLpGzQZeClWKHst23IsK8WgSesPsLU
 5wxPU3FATUfqL6iZm0ynNFMcxHw7hfOhqfriaSaJWrELdlju5KR111zHs6flZxy4ONwQyRO70A5
 s8gUznAA49UKuz6M+9u4vil+/ck6oLqC+8jAr2hhvZoPw14ZSmWno5AnLLzelPkM3hEZomj5Rz1
 q8AKMC6sH/15e2lhsWg==
X-Proofpoint-GUID: MrBbUWhbILFIB0ctdvaG8f3-PN4nAZD8
X-Proofpoint-ORIG-GUID: MrBbUWhbILFIB0ctdvaG8f3-PN4nAZD8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMCBTYWx0ZWRfX8EcpA9gpTWjp
 W4imReF2i2m/DuGEVEnT0BlR1hr04S9oiugx8p+7ojtpev5A/3Ox3nfrBBU+rs1uE9WPHVeZniQ
 F6V/qSmgb26CFhZ+S2Yc+ObwKgOskOI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_235132_502722_630B61C0 
X-CRM114-Status: GOOD (  15.86  )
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The mailbox, OP-TEE and (non-atomic) SMC transports take a channel lock
in .send_message() and release it in .mark_txdone(), and use a mutex
for it. SCMI Raw mode calls .mark_txdone() from its deferred worker,
scmi_xfer_raw_worker(), so the mutex is released by a task that does
not own it. On PREEMPT_RT a task writing two Raw messages back to back
then blocks for good on an rtmutex it owns itself ("rtmutex deadlock
detected"); without PREEMPT_RT, CONFIG_DEBUG_MUTEXES and lockdep warn
about it. Details and traces are in patch 2.

As suggested by Cristian, v2 keeps the mutex, with lockdep coverage and
priority inheritance on PREEMPT_RT, for kernels built without
CONFIG_ARM_SCMI_RAW_MODE_SUPPORT, and uses a binary semaphore only when
Raw mode support is built in. Raw mode is meant for testing and
debugging, so on such kernels the channel lock gives up lockdep
coverage and priority inheritance, also for regular transfers when COEX
is enabled. Patch 1 adds the lock type and its helpers to common.h;
patches 2-4 convert the three transports.

Tested on a Qualcomm Hamoa IoT EVK (mailbox transport), next-20261221,
on PREEMPT_RT unless noted:
- Raw mode with COEX, without this series: two Raw writes back to back
  from one task hang at the first try;
- Raw mode with COEX, with this series: the same two writes 20 times in
  a row complete, no WARN, SCMI cpufreq keeps working;
- the same two tests without PREEMPT_RT, with PROVE_LOCKING: without
  this series, the first two writes trigger "lock held when returning
  to user space!" for smbox->chan_lock; with it, 20 runs give no
  lockdep report;
- Raw mode disabled, with this series, PROVE_LOCKING: the channel lock
  is still a mutex (the transports' instructions are identical to the
  unpatched ones), and lockdep tracks it without reports. Priority
  inheritance could not be exercised there: this platform only has the
  perf protocol, and cpufreq uses its fast channels.

Build tested on next-20261221: arm64, W=1, with and without Raw mode,
with and without PREEMPT_RT, SMC with and without atomic mode, OP-TEE
built-in and as a module. Not tested on OP-TEE or SMC hardware.

Changes in v2:
- Drop the unconditional mutex to semaphore conversion: use a semaphore
  only when CONFIG_ARM_SCMI_RAW_MODE_SUPPORT is enabled and keep the
  mutex otherwise (Cristian, Sashiko)
- Add struct scmi_chan_lock and helpers shared by the three transports
- Link to v1: https://lore.kernel.org/arm-scmi/20261224101510.787235-1-xin.liu@oss.qualcomm.com/

Xin Liu (4):
  firmware: arm: scmi: Add a channel lock that Raw mode can release
  firmware: arm: scmi: mailbox: Use scmi_chan_lock for chan_lock
  firmware: arm: scmi: optee: Use scmi_chan_lock for the channel lock
  firmware: arm: scmi: smc: Use scmi_chan_lock for shmem_lock

 drivers/firmware/arm/scmi/common.h            | 52 +++++++++++++++++++
 .../firmware/arm/scmi/transports/mailbox.c    | 10 ++--
 drivers/firmware/arm/scmi/transports/optee.c  | 12 ++---
 drivers/firmware/arm/scmi/transports/smc.c    |  8 +--
 4 files changed, 67 insertions(+), 15 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.43.0


