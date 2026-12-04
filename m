Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD70606A696
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 20:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M3EuNy0c;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n/4pOTf7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:Mime-Version:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=G0uej9ByBP9V6ruogOgGWHKD1JmuvTVutELXSefzAUs=; b=M3EuNy0cF99L2gyY6ZXAJMHKup
	ONTvDMdZmTAGFeyR0g/ItN19L0OW9tRCBVzp3VJzM9dHqdqKc90ngpPEWUSMHn1uV3FgEoLVZOVs9
	y1DD8nfZV+c2vr5hgplIE0Ft2MAFgzui52xAWbrM9PCrfZztKekQOJVEVrD8H+K72C1/pgjE2pq/Y
	M67z6sFgZcRoyD8sR8jBxRwBXUCp6oAp656qFq1S8O3sHn0+cuoSZxu8K7daT6UkFEiDWnAyzB36a
	RdGKNpjfx+GAFEGUaDdTBeB4RdTnFME0RoAiSNlsxKG+mwUv7vXKJ3MjCtcRMxWapdnofS4DpUaOT
	7F1qb9Lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaFx-00000001UN8-09oB;
	Fri, 04 Dec 2026 20:51:49 +0000
Received: from mail-ej1-x646.google.com ([2a00:1450:4864:20::646])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaFt-00000001UMP-0qxC
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 20:51:47 +0000
Received: by mail-ej1-x646.google.com with SMTP id a640c23a62f3a-c5101fd59e3so190573766b.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 12:51:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796417502; x=1797022302; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G0uej9ByBP9V6ruogOgGWHKD1JmuvTVutELXSefzAUs=;
        b=n/4pOTf7G5PRo5oOa5q4qC7ofdkMLpgmYGvOoKn5O+UmPK3b7Lqj2BZi+vJHMeTfU7
         Ou55li9uu4s9ipF30s4nlY7RgYS1QWkpYopA8qwMtndcdbySbigi5X+6wXmQtPRdC6TZ
         pe+CZ5feqeCl43PtZXHxd94oEQ+qsk1zjzv0bDFD5JSq0lSd6cBOM1MFySHMi+W2iJmJ
         1Bqo7GYmV5fvOvZ94XFAgpbFpSrXwLuePoAhVGQCv1f1ksoAhGQTB0DJdTzIq0KKqiwQ
         PWRU2xv7kdA68boIO7tDtmweMp6rhuws1UrWEeC7xjDWg0hP05eVJpNlN6E3evqkcS2b
         dKhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417502; x=1797022302;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G0uej9ByBP9V6ruogOgGWHKD1JmuvTVutELXSefzAUs=;
        b=UZc1AHTym0n4Kj5WPZ+2Ws6dAtFOL+xeKb6yC2JxwFt2s1qXUbjodT8lmxY04OLeYP
         xKYTa0SkE19DvA/yG6Q1rZ7eW/H/B28Vb9lzVHvSU5NZ8UbLcD5ifuI4ZJwXf67p9niG
         52nqtxNdF5QppY1CAoXNyk8IFo7gS46DMhW342MQ1kdj8A8gi0ucv24c/t3J7EU0tqlZ
         u+WJRpERTfZ1/Iku1MZGtYpLxNzFOdklF/c9RoUvbHzR72F8KMBONB9aZ0fosAbm7p3p
         Ko1FGR8kDked4apXP8BwC9rlsqdBEThqOb9yZvQusZXpAeraO20MXxPaOHfB7cKJE3pk
         QevA==
X-Gm-Message-State: APuU4Z/MtmPPf+c1j2QnXwdPCX0sy84em+Fi/z7OUe7eFu4+leC9SCNk
	MgDnn2qh+ymcze5vCR5m7pTDa9eNL0/erDZklBm1bxxsZATSu4q+Fn4HSPS2O3BJKW1TLyXn0rt
	uCQ==
X-Received: from ejcdo21.prod.google.com ([2002:a17:906:c115:b0:c52:5837:a6b2])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:8dc3:b0:c50:5005:8ed0
 with SMTP id a640c23a62f3a-c52621cac04mr244703566b.13.1796417501858; Fri, 04
 Dec 2026 12:51:41 -0800 (PST)
Date: Fri, 04 Dec 2026 21:51:31 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIANQnE2sC/x3MQQqAIBBA0avIrBtQ0aCuEi0qJ5uNhVoE4t2Tl
 m/xf4FEkSnBKApEejjxGRpUJ2A7luAJ2TWDlrpXWhrkhDmvUeEd8uI9OXTObmSGXfbKQuuuSDu //3Oaa/0AMRN1NWMAAAA=
X-Change-Id: 20261204-is-ttbr1-untagged-dd5ce49f0615
X-Mailer: b4 0.14.3
Message-ID: <20261204-is-ttbr1-untagged-v1-0-99ea9803d9a3@google.com>
Subject: [PATCH 0/2] Fix TTBR1 address detection under non-KASAN MTE
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_125145_295603_4AFC375D 
X-CRM114-Status: UNSURE (   7.86  )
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
X-Spam-Status: No, score=-26.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Based on for-next/core @ commit ca56f6d71fa6)

Small series that first cleans up some indirect include paths going
through processor.h so that the second commit can safely drop the
<asm/kasan.h> dependency from it while fixing is_ttbr1_addr() which is
currently wrong on non-canonical addresses when MTE is enabled and KASAN
is not.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Pierre-Cl=C3=A9ment Tosi (2):
      arm64: Include mte-kasan.h from mte.h
      arm64: Fix is_ttbr1_addr() with KASAN disabled

 arch/arm64/include/asm/mte.h       | 1 +
 arch/arm64/include/asm/processor.h | 9 ++++++---
 2 files changed, 7 insertions(+), 3 deletions(-)
---
base-commit: ca56f6d71fa68eee3fe05ba7fc1109d0ae994435
change-id: 20261204-is-ttbr1-untagged-dd5ce49f0615

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>


