Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76113606A686
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 14:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dy+lzCKe;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QBn4EY/v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:Mime-Version:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=geFsewKfe0r+6SFd29yJ+Ldih1T8UDFOzcyuGULaIc8=; b=dy+lzCKehahn5akkD6nXHIWayk
	WBT1d8YzbnzzBwhWGZifDQcd0SQrx2To6Bb3cKRgh7B4PlEANaVCXU6OPcn9BeXqUNG6YjhbTcycl
	5yDyDO/yv+GnWZkOiwpPMO2smhGvdQFe1HM3JHgnJu9QYjYpvs2nMxkmlM7Z01JhjJ/yZpuxJ54ca
	5fUHKEKC5i1Q9ZQq2VHRAwQc442L1SJb1sfXZOIWW9RRBMsXBrbVNEuBnAuFcVeLblDYLqMAyHq8m
	xu7YKF8PJAQHu4vIYw7K9nAOQ93JCPJBIXDelIamwh8CeXvTr1CnjcfGacOgN0qdb7TXZVfB5omqR
	XEgTYzhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPHd-00000008S4A-3qKC;
	Tue, 01 Dec 2026 14:56:41 +0000
Received: from mail-ej1-x646.google.com ([2a00:1450:4864:20::646])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPHZ-00000008S0Z-1a8H
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 14:56:40 +0000
Received: by mail-ej1-x646.google.com with SMTP id a640c23a62f3a-c504991a35eso283390666b.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 06:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796136995; x=1796741795; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=geFsewKfe0r+6SFd29yJ+Ldih1T8UDFOzcyuGULaIc8=;
        b=QBn4EY/vz62HrPIyhltL/JesHWUStYmBC2ocmB5lhgm7GVePPpzHk3fnMg57L95CZi
         M2wKVRY0YKetJhcjESX255EJP/Nl+yXjBbnYOZHwH65hoavHr7C5G1JZUhk45b3QIToY
         Y99woXGI6IIAmq0WH6o0lbC6ju29ufbVemT+99X+SX0lcBxh+4WUaFYAvAj0udjdo4Z6
         yaKElswdb+J089yIBuGzZ8X8eYHrXkUOtXK9PsFktalEfheEMzbHhHVfQLGGg3fOxJC0
         m7UlGitHsFwqoZWQVo2xwOvfT/s9tymSqA98Swv29BMfA+zzO68fCMet0l+1Mm6YMWi4
         I8eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136995; x=1796741795;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=geFsewKfe0r+6SFd29yJ+Ldih1T8UDFOzcyuGULaIc8=;
        b=lgy0vvURwjlybfS1vsgZzfBAE5gr1JTCW8O3SrsW7x4iy9e+m71cqnlj4rhL9KDDQ1
         VFNA4Xyo6sgZaYQM2hRKKexmI7zYci53N6ngCVggs28P9X4i0DNG2lVsjyRO20m+vaXP
         Eg3KF4EcmaS74+r/1+hdvNbBwpsvnro/eFOgS3lVHvIL8YpXzCFRwCrvcOYThFNBzQvq
         Lz96BwwbfgBAIQ0t4ouQ/hJYpXGxRJ8mi8F4qAHMQydZmm/bgrUY3G0+eXFM3gwMFQ/A
         SiqsoOjABPMNjL4rlzh897/zxCr+pbcaNnT7UtZ3ZrM2WrpmhcAJAGez5KIIrBrg1W4b
         HwRQ==
X-Forwarded-Encrypted: i=1; AL+hErF5qCFbWjFg7jTjNGBfEltBND/GgHs73Yk5WghJrkdiM6XKeaGJPSpXJSrsjy/c694h5mf64YXA6MjQlEPpVZol@lists.infradead.org
X-Gm-Message-State: APuU4Z8OGqu0ZHzs0EFY44nhIHN2X/ap+8xrETI43CE9o0F6EX8oEyVA
	VsN6KuWeIBVwqCONpnsJFunpDjfvk5jNLRQA8f6Dra8MrPOn+bYUWaGns2z2Z6dfEeHtlbdNcFr
	2Uw==
X-Received: from ejzp8.prod.google.com ([2002:a17:906:b208:b0:c50:516e:e261])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:365a:b0:c46:50c6:f737
 with SMTP id a640c23a62f3a-c513a88d971mr2406488566b.31.1796136994880; Tue, 01
 Dec 2026 06:56:34 -0800 (PST)
Date: Tue, 01 Dec 2026 15:56:22 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIABfgDmsC/0XMSw6DIBSF4a2QOy4JFx+tbKVxAHKpJFUpUNPEu
 PcSHTj8T3K+DRJFTwkU2yDS6pNf5hJ4YzCMen4R97Y0SCFblAL5lIkHXfaR3oFi4ta1xnbN3eg
 GodxCJOd/B/nsz470+RY5n+MFK3awKLuL1cFzJx9N0WqH2qr1UI1OxIdlmnxWTKCk2gwCqaqg3 /c/wTORWMYAAAA=
X-Change-Id: 20261201-mte-page-helpers-df6bd957ba51
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-helpers-v1-0-5aab4a7a7ebc@google.com>
Subject: [PATCH 0/3] Introduce MTE page tagging helper APIs
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Will Deacon <will@kernel.org>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	Marc Zyngier <maz@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, kvmarm@lists.linux.dev, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_065637_424727_2EE0FC71 
X-CRM114-Status: UNSURE (   9.29  )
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Based on my previous rework of the page tagging API [1])

This series aims to provide ergonomic wrappers of the MTE page tagging
interface, less errorprone for callers. It is a pure refactor leveraging
the newly introduced interface and decoupled from that series to avoid
interfering with it. By the end, the legacy mte_[zero_]clear_page_tags()
is removed.

[1]: https://lore.kernel.org/linux-arm-kernel/20261201-mte-page-api-v1-0-5e=
38d19462ea@google.com

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Pierre-Cl=C3=A9ment Tosi (3):
      arm64: Introduce mte_tag_[clear_]highpage[s]()
      arm64: Introduce mte_tag_[clear_]folio()
      arm64: Remove mte_clear_page_tags()

 arch/arm64/include/asm/mte-tagging.h | 52 ++++++++++++++++++++++++++++++++=
++--
 arch/arm64/include/asm/mte.h         |  4 ---
 arch/arm64/kernel/cpufeature.c       |  2 +-
 arch/arm64/kernel/mte.c              | 12 ++-------
 arch/arm64/kvm/guest.c               |  4 +--
 arch/arm64/kvm/mmu.c                 |  4 +--
 arch/arm64/mm/fault.c                |  4 +--
 7 files changed, 59 insertions(+), 23 deletions(-)
---
base-commit: 012e4bc01e339a65dc7c59181b5efb33b171d12c
change-id: 20261201-mte-page-helpers-df6bd957ba51
prerequisite-change-id: 20261129-mte-page-api-f285a514f1ad:v1
prerequisite-patch-id: fc2943d14606f01e9594700b3b8e616a4e66d1d7
prerequisite-patch-id: 87fc04e73de4eaf7d0d5ab4be5718e362dc47409
prerequisite-patch-id: 0925d5cf3e744a9d6a71462a7198cfea73bb737c
prerequisite-patch-id: 1ef6c57e30b209f30577f98d8e289e77977964ed

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>


