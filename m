Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE3E60A3827
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eNha3SxA;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bJEHSff/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dZmnfinyQUFKUNkPFREiU600gtd5czXifo3jX1lTBLw=; b=eNha3SxAEojJZX+FHDOpxd80Cc
	Mll5HMsKEl6qpnM1DIYbeCZJoMl8NtT765XgjpjspTQSWqqtHX+oicRmyUieJZAQqeh+Qm4MjmZ7I
	9BJrfdGesmrq23Gmjf+Oobv1TQYkksyO+W3TOjyVI+Xrta4BKvocwKA20AskUu1EbtNmzxc7DQlDS
	KPlSb7QAiinpsHWP+NHyx63cneOnmNc8RjmbJZxpzPWn837lDIX/sfSHRPB2l7AV7gQXRM2dxCIh1
	k69SxYXnOovUweBlY7Qr1xHDy8ZQFc6hd6Xu7o/TYeMxM2Cw6EtIxwM9pH1Ifzn53B69RslZm0ug2
	mWg208hA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawdZ-00000009JIs-2L1h;
	Tue, 08 Dec 2026 14:57:49 +0000
Received: from mail-ej1-x646.google.com ([2a00:1450:4864:20::646])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawdX-00000009JGx-2IIu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:57:49 +0000
Received: by mail-ej1-x646.google.com with SMTP id a640c23a62f3a-c557d82fab2so65116966b.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 06:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796741865; x=1797346665; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dZmnfinyQUFKUNkPFREiU600gtd5czXifo3jX1lTBLw=;
        b=bJEHSff/4HHQPQe4SYL+J2inZZuTVtKnHqIcwik1FcUbYMRbJicskx1CyVxbnfhVVw
         Aep9rH76kHV8YF6cX3ptVXbpq9FMJmY5D95Wdozh2kQ33awMlU0rRYUSKf1q+qjUqHFv
         bnpcTKDfBluLEzWWqzmNABqvDnVmXUMtysDyKpw1eJrcyBkJcHewlBPC4VouHwuzDpSy
         kLIs9zlEwV/c2iIwOTLBccXXe1/2y7BnekjiZTCK95eG1+syA2f81LwmggOLSTAAnFo7
         qBLNxBVG+6r9cIe5iNMk4yL371PF3O0qM5ReRB1MkMcmt3ZAf2PDnsqGbvPExwaZaYJ6
         jzlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741865; x=1797346665;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dZmnfinyQUFKUNkPFREiU600gtd5czXifo3jX1lTBLw=;
        b=H0gjUROfzntgcF3aOiPGahJ7yGT86Row86xhrJ0vLGTo8pIfddbgrN6F1++M6kJAVr
         EzUJEKjyhyNcVEGsHzFmPiQqC60YJ4OIvkw+0QPprL7GXNy16+XjLs/hKwBZDh8owft8
         ZT1UbmZ9ONNq9LS0MGKrqjug2QoUvUsEEOuhkkghArbGDMcn3lPKQW0oE7dYTvo8bzNP
         4cqHPivHRz71d6tGieqhVT4EuQcKowNTi7s/pqPC+UMNAyjCZkSBzR2PG0hwkJOcpn16
         WTGR9pG0DoqxBzypg/D+r76RCT8bfKhDKcNJOr3RRwfqcpxnhcaVV36QWbiyZqxYOjR+
         V8Yg==
X-Forwarded-Encrypted: i=1; AL+hErEfv0Tp2a9uvbh60qud0NBoHKYBP7nthPABFayFSdyBEu9RGVveUtXDVqRb81af4XSqccvgM72yfdfBpuMwpQ8y@lists.infradead.org
X-Gm-Message-State: APuU4Z9LSJTBgPZBWa9WkAp11xV1SNz9iOLxoapPyS3Kfg9ddnEJmRfB
	NGFKRczTPHs+emW9mj3hEkvW7lbSufV1LBB8qql42HFp3EHqzt8eIzRwSgRtYJCcwaCpdITCWOP
	nVw==
X-Received: from ejuu26.prod.google.com ([2002:a17:907:c6da:b0:c3f:c35a:7704])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:d54a:b0:c51:45a:1a5a
 with SMTP id a640c23a62f3a-c5576228ab1mr230878966b.0.1796741864998; Tue, 08
 Dec 2026 06:57:44 -0800 (PST)
Date: Tue, 08 Dec 2026 15:56:47 +0100
In-Reply-To: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261208-mte-better-tco-v1-1-58c53f87610a@google.com>
Subject: [PATCH 1/8] arm64: Clear PSTATE.TCO when enabling user MTE
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>, Peter Collingbourne <peter@pcc.me.uk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_065747_597822_64BAC712 
X-CRM114-Status: UNSURE (   9.58  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On kernel entry from EL0 with HW KASAN inactive and user MTE disabled or
in async mode, mte_disable_tco_entry() leaves PSTATE.TCO set to avoid an
expensive write, as it assumes that EL1 tag checks are not needed.

However, if the thread is in the process of enabling sync or asymm MTE,
set_mte_ctrl() updates SCTLR_EL1.TCF0 without clearing PSTATE.TCO! As a
result, kernel uaccesses miss tag faults until the next context switch
or another syscall i.e. the only potential missed tag accesses after the
prctl() is a signal frame write.

Clear TCO in set_mte_ctrl() immediately after setting the task's SCTLR.

Cc: Peter Collingbourne <peter@pcc.me.uk>
Fixes: 38ddf7dafaea ("arm64: mte: avoid clearing PSTATE.TCO on entry unless=
 necessary")
Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
---
 arch/arm64/kernel/mte.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kernel/mte.c b/arch/arm64/kernel/mte.c
index 850bcee21e77..a089676e6280 100644
--- a/arch/arm64/kernel/mte.c
+++ b/arch/arm64/kernel/mte.c
@@ -414,6 +414,7 @@ long set_mte_ctrl(struct task_struct *task, unsigned lo=
ng arg)
 		mte_update_sctlr_user(task);
 		mte_update_gcr_excl(task);
 		update_sctlr_el1(task->thread.sctlr_user);
+		mte_disable_tco_entry(task);
 		preempt_enable();
 	}
=20

--=20
2.56.1.987.g2ec0ab4260-goog


