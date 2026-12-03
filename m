Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C12A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gp2DXvK7;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=T5AhG9Gv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JYAv5CswDMm0PdLW8xCOGSJB/vnpnEYEjQsNlbLAj+Q=; b=Gp2DXvK7a1Wtw0JYKp+NrX3fIa
	e3AaB3Ohpp+IFXYuuD9tTrAPlvTAubaCOkHgVgg0vszkSiL910Gr2cmfA0Sj73lxp0tFPaj+fC5qE
	metOD8kPTTur+JN6rUS9L1Rbj+EguYkgLwoC+rS8k8uUqlsJncO7+3hUffN0rgBsKB81F6Js+ncMd
	OAt08CSwGZQpoNEdGEZ4MVbhUcWhVOYukCiRX/08ncH1CTJsGy8mSTKAe7Z3TG5N6nwE5nGvJhrFq
	vuYrD9MzuSekTMRNVc2vAUHUMrWMsxG/R59A5awPvNgio/biftLuyEn+V6koSmhYDnPCh12J2VCpa
	l0wQgIMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3D7-0000000E10n-0dVW;
	Thu, 03 Dec 2026 09:34:41 +0000
Received: from out30-98.freemail.mail.aliyun.com ([115.124.30.98])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3D4-0000000E10D-1igJ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:34:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796290475; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=JYAv5CswDMm0PdLW8xCOGSJB/vnpnEYEjQsNlbLAj+Q=;
	b=T5AhG9GvM7oKFdzZYjCCdaLjRAB7bNlEmv5W7KKh9dX4UnHzlzaGLWvWbayQKcfPOWHv2kxqA7a+Ao6Pe0rlrKVaxtFNcN97DiwsaAI6eJQLmognKbBNFxN+TgNbPvV8DZrzEchTxj3CsTLL6H+eIz/rmGzmWFXZ8UYTWUaRg1U=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R541e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XGDuMnM_1796290463;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGDuMnM_1796290463 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 17:34:34 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: andre.przywara@arm.com
Subject: [RFC] firmware: smccc: lfa: Inventory and notification failure recovery
Date: Thu,  3 Dec 2026 17:34:20 +0800
Message-ID: <20261203093420.3433195-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261102165421.3651202-1-andre.przywara@arm.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_013438_671710_64E24310 
X-CRM114-Status: GOOD (  14.13  )
X-Spam-Score: -17.6 (-----------------)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Cc: mark.rutland@arm.com, salman.nabi@arm.com, lpieralisi@kernel.org, linux-kernel@vger.kernel.org, sudeep.holla@kernel.org, nirmoyd@nvidia.com, linux-arm-kernel@lists.infradead.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andre,

I would like to discuss the recovery semantics after an LFA activation
and after notification setup failures. This is a design discussion only;
I am not proposing to transplant an existing implementation.

1. Activation success versus inventory refresh failure

Once LFA_ACTIVATE has completed with CALL_AGAIN clear, the firmware
handover has succeeded. A subsequent inventory refresh failure does not
make that activation unsuccessful, and CANCEL cannot roll it back.

The public implementation already ignores the inventory-refresh return
value after a completed ACTIVATE and reports activation success. An
earlier downstream 6.6 implementation propagated refresh_ret, which
could invite userspace to retry a completed activation. I think the
safer model is to preserve the public success behavior while marking
the inventory as refresh-needed, logging the refresh error and
recovering it independently. Success here means that the firmware
handover completed, not that inventory refresh succeeded. Until a
complete refresh succeeds, all sequence-based operations should remain
unavailable.

Does this match the intended ABI? If a special error is still preferred,
how should userspace distinguish "activation completed, inventory needs
recovery" from a real activation failure without inviting a retry?

2. Refresh recovery model

Before any retry can be safe, refresh itself must become fail-closed:

- Invalidate all old sequence IDs immediately after activation, before
  any GET_INFO call.
- Treat an error from GET_INFO, any GET_INVENTORY, allocation or node
  update as making the whole refresh incomplete.
- Invalidate all sequence IDs again on error and keep sequence-based
  operations blocked.
- Never treat partial enumeration as success, publish a success event
  based on it, or merely delete the "missing" nodes as if the inventory
  were valid.

A possible model then is:

- Invalidate every old sequence ID before and after a failed refresh.
- Remove invalid nodes while keeping all sequence-based operations
  blocked.
- Only after that cleanup completes, attempt a bounded delayed
  re-enumeration, for example at most three times.
- Complete the inventory and cleanup before clearing refresh-needed.
  If userspace needs a recovery-complete notification, should we add a
  documented KOBJ_CHANGE event only after a complete successful refresh?
  That would be distinct from notifications for individual node changes.
- On persistent failure, remain fail-closed rather than allowing stale
  operations. Remove and probe rollback must synchronously cancel the
  delayed work.

This raises several questions:

- Should upstream attempt automatic recovery at all, or prefer an
  unbind/rebind recovery while remaining fail-closed?
- Is a delayed-work attempt limit an acceptable policy, and who owns it?
- Discard old candidate snapshots on invalidation and rescan after
  recovery. Before any automatic activation, revalidate the UUID, valid
  sequence ID, activation_capable, latest activation_pending and current
  auto_activate setting. Also clarify whether auto_activate and
  force_cpu_rendezvous are intentionally retained by UUID across node
  recreation or reset so an administrator must re-enable them.

A delayed retry is only best-effort recovery, not a guarantee that a
persistent firmware or allocation failure will eventually resolve.

3. Notification allocation failure

The notification path can lose an update when its candidate-array
allocation fails. Moving a GFP_KERNEL allocation outside the list
spinlock can reduce that failure rate, but it cannot eliminate ENOMEM or
guarantee that another edge-triggered notification will arrive.

If a pending update must eventually be handled, would a single
serialized work item for rescanning be preferable to a synchronous retry
inside the notification callback? The budget-exhaustion, remove and
probe-rollback semantics would need to be defined at the same time.
Would that work item share the inventory recovery path, or should
notification retry remain a separate mechanism?

Three concrete cases I am trying to avoid are:

- A utility repeats a completed activation because the write returned
  an error.
- A delayed retry survives remove or probe rollback and runs after the
  resources have been destroyed.
- A notification is lost after an allocation failure with no later edge
  interrupt to recover it.

My current preference is to agree first on activation/refresh-needed
semantics and fail-closed behavior. Only after that should we discuss a
bounded inventory retry. A small change to the notification allocation
context can be reviewed independently, but it must not be presented as
a reliability fix.

Real EL3 firmware, notification and fault-injection testing has not been
run for these cases. Userspace activate-write retry behavior after a
completed activation has also not been tested.

Qoder, an AI coding assistant, helped analyze the public LFA code and
these failure paths and draft this discussion. The submitter reviewed
the content and is responsible for it.

Best regards,
Jiangtian

