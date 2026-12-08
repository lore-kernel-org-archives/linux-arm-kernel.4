Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC14606A690
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J/7s//Ap;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZEQRWS2u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:Mime-Version:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XVSUUJxBlA8dKyOeAxInVEGg9k2JQG1WRF9t6adbNWM=; b=J/7s//ApEGgnsWdsAIzzkJXGEz
	+TW7qZPtod9irpLsUgo0QdzyD03iQ+gKG4IKpH7K/E84ZCyNZAtl2Ponbq8ed7gu3IocXlsce8ZR5
	NpLG7cNtqTFLcNA0KeLKGuDKSIV3D9fOY9gjHh8HEu47P8buk+09NsrpzNbAUw5W4Ay1gbUxQoR0i
	RapogtmrVJoyWUk3LAwfS00Sox4JNizKYeSermUKPA+Bp295LlA8NvmEK/JclNla6uli1COJkmNJH
	gVh+Qoqhqr28MRSvAYMZ85lI18GvA7EUS5TC8y6S5w9ntkE4z9YpvXSMOio6okTozWa1cj7l9dieD
	Eqy5eFeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawdn-00000009JP2-0dVz;
	Tue, 08 Dec 2026 14:58:03 +0000
Received: from mail-ej1-x646.google.com ([2a00:1450:4864:20::646])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawdY-00000009JG4-2dp9
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:57:51 +0000
Received: by mail-ej1-x646.google.com with SMTP id a640c23a62f3a-c558b99e743so35778566b.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 06:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796741864; x=1797346664; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XVSUUJxBlA8dKyOeAxInVEGg9k2JQG1WRF9t6adbNWM=;
        b=ZEQRWS2uWxBq4kzHlZpwLrTHv5f+3LOYUhJ/m8BWwj2Oos9CsGEhuft02N35zeFGcm
         YkkDPWGa1fh8CD2kCPT0epili7gdDtRKA/kTHCgtcw06YZLnAU3cYduXe0n/bVuepyz1
         AZ5uwtvhA3c0eZAJxvhM/hP9prRL6UiMdpNqPvYfVzALuUjZb8xEURqA1sPuPDSG344b
         yZJhpG6osHdVlwQpVWgQtUqZR92wNvGURPiRCPIdYfnCwh7wNOtzjedvLxHEheJ+GhDE
         XIskhP/7kxJSCQw5h32dXXxyzXE/0RRfiGmxhguF6OsYMX4YFCGcJvX63l4aa8NnN+p/
         AlSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741864; x=1797346664;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XVSUUJxBlA8dKyOeAxInVEGg9k2JQG1WRF9t6adbNWM=;
        b=y1c/yD6dDvt7viTqNrUiOi/Ilne118uTNVND+4rda7HlWgPzI0aI4+q3cA4lmxssBG
         VkWVflkslQHnnZsXjm4vtUwqUx0UFT2DgTKNs875gs25/2WTs7n2OOq2J2ufAZIVLaFY
         miYpX856ty1qu6RwUGYecPu9x7G8trva+N49/D5sWVvRmhLpTpkElrJAi0tTH9W5xW4f
         +duDVpAMZVIofMtnR1SyIujnvUH1mwdi5wJ6ekHqp+JQUS0u/bMeV1g72F/zy2oGdZZw
         yhogkDw/KimbyZWv4FO4Ycv1Y5xVFSPW7XU2456L9iPL8Uc/NUsDG5edK0JSfS1Cq+sD
         ayYQ==
X-Forwarded-Encrypted: i=1; AL+hErFkyL3SFKRx+yX4Z4Vut+qK+XzFDijyAX0IlY6WxD/6DnMfI9+ySR74lnsFouGqKYcv8kqM31CgPmBQZQTj2MXX@lists.infradead.org
X-Gm-Message-State: APuU4Z8T9SwGiE2dh93HgdTngZSXs8KohJdxz9iHeL/QviWqVfZrC69U
	K5WuLhqnehK7d7YNisgYvplQphdbH7QzlDSMEVrTP5kBpBailO3OQo7wpaywH9a72OWeMcKzhEG
	WdA==
X-Received: from ejdf27.prod.google.com ([2002:a17:906:85b:b0:c50:adbc:15ed])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:3ea1:b0:c52:3373:80bb
 with SMTP id a640c23a62f3a-c5261a3b450mr905691566b.6.1796741863884; Tue, 08
 Dec 2026 06:57:43 -0800 (PST)
Date: Tue, 08 Dec 2026 15:56:46 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAK4aGGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMT3dySVN2k1JKS1CLdkuR8XVNDQ/PEpETztEQLEyWgpoKi1LTMCrC B0bEQflFqYSnQ3BKoYG0tAAw83+91AAAA
X-Change-Id: 20261204-mte-better-tco-5117aba7fa84
X-Mailer: b4 0.14.3
Message-ID: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
Subject: [PATCH 0/8] arm64: Optimize PSTATE.TCO-guarded sections
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>, Peter Collingbourne <peter@pcc.me.uk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_065748_716768_C9527D21 
X-CRM114-Status: UNSURE (   9.23  )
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

This series is a collection of changes around PSTATE.TCO, aimed to
increase the runtime performance, simplify generated code, and improve
readability and maintainability of the MTE support & KASAN integration.

It is extracted from my previous series [1], which I'll abandon in its
current state. There are a few more changes (patches 4-5) and [6] was
split up to simplify the review process:

- patch 1 (based on [2]) properly unmasks TCO on user MTE toggle
- patch 2 ([3]) only toggles TCO during uaccess if needed
- patch 3 ([4]) only clears TCO based on a KASAN state invariant
- patch 4 is a pure refactor, simplifying the nofault macros before 5-6
- patch 5 moves legitimate kernel accesses out of nofault TCO sections
- patch 6 ([5]) further simplifies and hardens the nofault TCO sections
- patch 7 ([6]) introduces set_pstate_tco()
- patch 8 ([6]) uses the new macro to simplify the KASAN TCO integration

[1]: https://lore.kernel.org/all/20261107-mte-kasan-split-v1-0-d84ea5f30f94=
@google.com
[2]: https://lore.kernel.org/all/20261107-mte-kasan-split-v1-1-d84ea5f30f94=
@google.com
[3]: https://lore.kernel.org/all/20261107-mte-kasan-split-v1-4-d84ea5f30f94=
@google.com
[4]: https://lore.kernel.org/all/20261107-mte-kasan-split-v1-7-d84ea5f30f94=
@google.com
[5]: https://lore.kernel.org/all/20261107-mte-kasan-split-v1-5-d84ea5f30f94=
@google.com
[6]: https://lore.kernel.org/all/20261107-mte-kasan-split-v1-13-d84ea5f30f9=
4@google.com

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Pierre-Cl=C3=A9ment Tosi (8):
      arm64: Clear PSTATE.TCO when enabling user MTE
      arm64: Skip TCO toggle on uaccess with EL1 MTE off
      arm64: Skip redundant TCO clear post-kernel entry
      arm64: Flatten __{get,put}_kernel_nofault()
      arm64: Limit nofault TCO section to single access
      arm64: Check MTE state only once in nofault access
      arm64: Introduce set_pstate_tco() helper macro
      arm64: Move arch_suppress_tag_checks*() to kasan.h

 arch/arm64/include/asm/kasan.h          | 15 ++++++
 arch/arm64/include/asm/memory.h         |  2 -
 arch/arm64/include/asm/mte-kasan.h      | 64 ----------------------
 arch/arm64/include/asm/mte.h            |  2 +-
 arch/arm64/include/asm/sysreg.h         |  2 +
 arch/arm64/include/asm/uaccess.h        | 94 ++++++++++++++++++++++-------=
----
 arch/arm64/include/asm/word-at-a-time.h | 24 +++++++--
 arch/arm64/kernel/mte.c                 |  6 ++-
 8 files changed, 104 insertions(+), 105 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261204-mte-better-tco-5117aba7fa84

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>


