Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918C3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 11:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=duXy3ehX;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwRAWVyf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CHlUudSH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c9ed3SnLIZtCy6OYtNzbhCKRAYnYa5nSey8Hrx2PzTo=; b=duXy3ehXrC2pON
	kMqELNpg4H62RiBLL3nzLevuqIImbO6X3q1C6zf6Idahxk0zeeZ4DSSgMtCIVm9JkQzpjqfTpUczk
	QfO3xeWji4UbCCLLqYNiKMkR0+6oAoi+Z3CB/QDkKgwZooumItATRlwyg0Eq8cJOZko2YI+lUDzKY
	7cBgOmCmNeoyDz4JilaN8IyhCQfuvEsCo3CG+PsRyaunckAGJjoDiqJmSgmvqLbmY+Te2tbr/N7g/
	zUYez1JALJyrMAco1dzA6M6+CDGeJ1eMF/5dazATMuZWliNDCWykfIWwDlBMIDQJCRcCNYlBzt3yF
	2hMSUYqS8/RlvVwhJ0lQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggZN-0000000Ewe3-032i;
	Thu, 24 Dec 2026 11:01:13 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggZJ-0000000Ewda-0zoZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 11:01:12 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93bSA1284194
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 11:01:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=c9ed3SnLIZt
	Cy6OYtNzbhCKRAYnYa5nSey8Hrx2PzTo=; b=BwRAWVyfp/u7tpoAWobscWOtDcv
	R40uTaIk1rEy460H8BCBSh3yIKTHgcGQijUnpcr9z6o3mIqvjC/las9vQtgxAXdi
	fp1zRZxgv6fmIt1skfoQRtQKFCz74ET68r8xJTTgawd2dcUBio+XW3TTmYSGbUBq
	veAjQg8u/6tFXXgWcTaqCI+hUWbrL4yKDD/uAf7TG5HRvw2Cs7iHpfrpq3xPg77P
	T34XXpNuOeXb4Cdjkd+e116OZgyljkJ/9d71SAFnz7JU9XyIFCIPyKs0yOXjJWVq
	DKP0/KYBiLSsRbNh7M2MdNmqRhEBsE4XS3EcIwCdB7uC714L4dSruu8iluA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stcrjs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 11:01:07 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f77b3446ebso32038405ad.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 03:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798110067; x=1798714867; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9ed3SnLIZtCy6OYtNzbhCKRAYnYa5nSey8Hrx2PzTo=;
        b=CHlUudSH+O98JGyOK4UMDHmDUw+47st8LxArNp6fc7jg8xF72nxtwD5cizmiHGUKK/
         5+CcMdxlGZe05RTQFewm/YE+VvcS2VXZgtEjB18MSREKwdhGyDd0hbX6eK9WiEPxMF6O
         hL/hQ5BKqiERTvWe4ksXeorg4mzuCiY8JpUEppUeibt7215l39lWSb8ukDdCkWY7PdTX
         k/aNLKDEZ1R3QQg1tXb6JJE0rhS0u2/ikKrirmyCgKJRMprKvm4Mns3+u80G4HvjeKic
         kmwoZuZxnIbkO2QnhZDsMlnklNntmPdw8Gfv8OdQKJm0WG/jZkvLbm2PLiOaOD1uEOVd
         Ry8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798110067; x=1798714867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c9ed3SnLIZtCy6OYtNzbhCKRAYnYa5nSey8Hrx2PzTo=;
        b=1TE2MFclMhaii7Kerz+ULCSdDo2HMsKMtlaM34av4LJQ2rtJtIc35H+xqO8SHRp8rr
         DIvAGPCVywt79cHrLbV2CCLqp1mpAYt5eTKbl+ScSH2GcnSrdpVsEvRS+wqKqgg6ZsQT
         dCgGq23CUGHf2LglNyBAry4cr4UQN/o5Z6PQKB5YE1xHTJ4SorXQlhlTcSjhQK4yYXvY
         XWUWbCl3iCGdYnBQCKnKTiq/7iMJ1Ux7pk22KwlDX123rxuzoLKrOEhwxESxtr/fAua/
         46Hlm8LHOzULB5gsFROYBneZ8xW9FZeVJ7VliNNfpfvT4hJFHPnVya2pkEKVOLdaMXDd
         G8yg==
X-Forwarded-Encrypted: i=1; AL+hErEuy6T2wK3HlmC9JhZj+GYVJk2sOyzykeqtj2Pm+fXZvTNr2bU1FwaWceV5NZmK3W1pWo14u9nSeR7kP0ecABWm@lists.infradead.org
X-Gm-Message-State: AB4q+uHN5gbxd+Gra7iDtNSfIWxas3fNekFauUfBQK4mR2kTUGLZs2+j
	ScIqQrV6ma1kFY/AV2gDfxCSIyry+RbKldOr0ni1aLlgmKo8fGvX9GvVIaoeVOMvsGqhPu6zvJ5
	9s6AiGWH9GNgAvVwqusj8MlDP5gDJPym4we6esNRYzJHW4VVwui2eMkmQ6lS6Bvjbd+NZRWQDx8
	Xwqg==
X-Gm-Gg: AZFdTZfl5cQ5+9P5k9qStAjtCDXD6Sudy3fWOURBWwGPzRJe6sBE6J8sqWi+cU7bQ5t
	53T5NI3AahuJZEe9S8CnVYVk9DG/pT99UnTWSguyI+LjO8P2kBAO4hHef0+YCNfkwRfDqIN2vNS
	QojKGmCRN7FKoRjoV/xFp77oDU+TZDczuPLVXTdwcfYs8KKTwT4medIU8G8023zSw5peOZ0+7P1
	y6530lcijX2QmgynfTp9V+iJPS5rKTK0RNnpsK8CuQh2NDVC2txgz3t4k7E3V8FrDwjzp62Ze9z
	i0N0Nv51KFY9CpoTheURTvRXGnclWW/DPHJqZ1K9kooAt7zpiSDfiRNhFaElrKEFNwOX0b5YCdu
	t6YO/vVW49mhWxnviz+3AZULEDDs3xfdS6KTZx8TClaZ7ZPvoIDDEOJ8whaByP/ijQ8tcTCLPwe
	wuxaA=
X-Received: by 2002:a17:902:f651:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f77232060fmr70239255ad.25.1798110066735;
        Thu, 24 Dec 2026 03:01:06 -0800 (PST)
X-Received: by 2002:a17:902:f651:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f77232060fmr70238815ad.25.1798110066171;
        Thu, 24 Dec 2026 03:01:06 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm106783915ad.70.2026.12.24.03.01.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:01:05 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
        bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
        jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
        justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: Re: [RFC PATCH 1/3] firmware: arm: scmi: mailbox: Use a semaphore for chan_lock
Date: Thu, 24 Dec 2026 19:00:55 +0800
Message-ID: <20261224110055.2974815-1-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-287187@kernel.org>
References: <sashiko-outbox-287187@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MyBTYWx0ZWRfX6NwNXk0CCtnO
 JbkCcZDKbgaZs+XafsG2N/4aTFc6P0LNZGOqOksG3pYSuThEu5h+P3ZWI1fWkrfA5rDdiiZDwLH
 3fQAJenTYAGpDj3kyDjZ0eOSCK0JZ+M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MyBTYWx0ZWRfXzTm+GUbEan/0
 yA4Es64c6ce3N1th0L3l3wKPquVqp49NfDvqzXvTQdLPtpuzWpsZF0tIqeloea6w0S950JvDRiG
 Knskb8CIRTUE3qCf7JcQmnkqE7viJb5OfMXjOz6wLU+RRhTG+00UKChVBpieYjC4FJxKdjNvotX
 2YuNKLNNBlSKn+pL6TyqHJ7hqbqzWVF6a/6auPTxzoDUyc8u7/yHFJcjqjMfyOuA8cMbKm36vMi
 WxRJZ5ItFPC532pXb+HghPTf6i4FsAqn2BmcmZ9J0DYaO4B8tLT8erFIJBqk8a659vDrhLTi7lm
 fZUWunJM31F1F+5EJeQLR6qp0PcxxS7TAMbWnhAQIGvHv23na1zMkWuu2X6c+TbB+/gzUsQL+d+
 Kr8v7FsY711h+DLDZzINanrWRcvFTUjyBDLR9WanY4VK1yzOS/2cjUdFV7X+2r/H53wMxKXbuM9
 cQ2lYx7M/4nyNTBuXrA==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2cfb73 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=7gAuxjhtCFJPv6JdQp4A:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: byBp3JQTDED8vrEoWmLuk4n-oGk4VK_d
X-Proofpoint-GUID: byBp3JQTDED8vrEoWmLuk4n-oGk4VK_d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_030110_570934_8C29E3AF 
X-CRM114-Status: GOOD (  17.04  )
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 24 Dec 2026 10:23:37 +0000, sashiko-bot@kernel.org wrote:
> Does replacing chan_lock with a semaphore regress PREEMPT_RT scheduling
> and locking latency for normal SCMI mailbox users?
>
> Without priority inheritance, a normal-priority holder preempted before
> mailbox_mark_txdone() causes unbounded priority inversion on PREEMPT_RT
> for higher-priority callers on a shared channel, such as the
> SCHED_DEADLINE schedutil worker (scmi_cpufreq_set_target() -> do_xfer()).
[...]
> All SCMI mailbox users pay these regressions even when
> CONFIG_ARM_SCMI_RAW_MODE_SUPPORT is disabled.  Fixing Raw mode to acquire
> and release chan_lock in the same context, or keeping struct mutex for
> normal transfers, would avoid this.

Agreed. The semaphore takes priority inheritance and priority-ordered
wakeup away from every regular transfer, also on kernels without
CONFIG_ARM_SCMI_RAW_MODE_SUPPORT, only to accommodate Raw mode. The same
applies to the OP-TEE and SMC patches, so I will drop the per-transport
approach.

(Adding Sudeep, Cristian and arm-scmi, who were not on this reply.)

For v2 I am looking at fixing it in Raw mode instead: let
scmi_xfer_raw_worker() also do the .send_message(), so that send, wait
and .mark_txdone() of a Raw transfer all run in the worker and the
transports keep their mutex. write() would then only queue the transfer,
which matches the intent described in raw_mode.c of not leaving the
write syscall pending; today it already blocks on chan_lock (and
deadlocks on PREEMPT_RT) for mailbox, OP-TEE and SMC while a previous
Raw transfer is in flight.

The side effects I can see:
- a send failure can no longer be returned by write(); it would have
  to be reported through the errors entry or the kernel log;
- today Raw transfers are already serialized per channel on mailbox,
  OP-TEE and SMC; with a single worker they would be serialized per
  instance, and on virtio and PCC they would lose concurrent transfers;
- a pending delayed response would delay the next send, unless the
  delayed-response wait is split out of the worker.

Cristian, Sudeep: would that direction be acceptable, or would you
prefer another way to keep the lock acquire and release in one task?

Thanks,
Xin

