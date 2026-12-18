Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4949E606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TxzL0JSU;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=ZT3QCiGM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=12VR1bDQV1hb4rm3GvX3wtqe4vvhiwA901o5RDWi6x8=; b=TxzL0JSUJRdmGd0jEF+dDIACn2
	47sevikWlG4/7bsCBsOPzBbGV4IjlrS/uLrEg35ZT2oRgO+7gsTyqAyM+A+4IbsrgkiNKo08t1vkB
	nW59ox3lkq0qL0BGFz2YSqU0q2rFhzDBI4fKuLR0bW4AM7D9aTp2CTSmI67dMtsGkdIAMkrrQqUN3
	gGyrnTpdgLoPreIFlHKu4QdPdlcxvKibjpeY3ysIoTUa+5yVCuH+VSF4o4pR6k3DHdYWMgnhLq1cY
	sL01RCyF7uEnFWVYShqOTruV/RM0eA++aanduZ12900BQ1Fe0K2Q/v47WqSC+1RZ33bwVaXec33Yi
	1ydFKRvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeW32-000000028tQ-0YSg;
	Fri, 18 Dec 2026 11:22:52 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeW1j-000000028bu-24D1
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:21:46 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so1302960f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 03:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592887; x=1798197687; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=12VR1bDQV1hb4rm3GvX3wtqe4vvhiwA901o5RDWi6x8=;
        b=ZT3QCiGMRtSLTrWTK2LSSUnoCkbFj1Gj96q7srO9v9mnDbRZU6xqA47igq8hnua+aw
         qPEk6OOmODcrskL9n+EyRzYi4pVgYBg1yHOoQoGpm4ZtJ0ahU3f9XC0d8qAvlzBUXjHM
         XiUdvL8O3jkV0GhQeTfEGuZTKiNysoceKlfWXCXTL0HRCEqoWkFzvG3S/si8Nh1Z7VNL
         rdD503AWgCKJly59eY3OJfBlaRXzdxdTu2t3cxWeXuZySZiH8x07yXvfANsnsdqZC45X
         zUZxqYdJwvDH+cfNLQxa3NY7DIXlGTduKe2cHsGXmrsBreQxGWHwL5xjeBNqL1bL4/Iz
         MryQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592887; x=1798197687;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=12VR1bDQV1hb4rm3GvX3wtqe4vvhiwA901o5RDWi6x8=;
        b=K82XtAQ5J8QlUexH3WtxQIIrkRE0kG/IcJD46hvKHEQHCVnEsLAQETt8fTGPb0SWKH
         GL1L5Ar+MKGfQGBFVkrWSmFNs57ccj4+ARtnu6GhUjCJ7n9YIf1bMB1bIgueDILmUsbK
         arpJAj36KIznaybEDkSJXCfQY3U6BDxxlaTf+9LpCeBb1KmucofM6x9zOn+VnV8x9CRk
         Y8xWR8CVXkqXTVnUgy57O4LncaMTir3KwbQv7Z6FQ9u4dNbSgNA7yt2nvSbrJQ7AEvEK
         qtKsG+5ycpE4aKVtrnazcAH+jkSFLeRdYt2bYCzyE6qSi/w9B7ILtjxCa8KkRnOdGmg7
         1Mag==
X-Forwarded-Encrypted: i=1; AL+hErG3h2jlL85ZcOVmLRMN/HDwZ8FUWP78el0ta21cvhSxK95qiTk0JCB/jOhudjk7/+64Qfp24liV138j4jTbzIMH@lists.infradead.org
X-Gm-Message-State: AB4q+uHRwXtojKKMp0P+WaXcgfkiPs84D+RFbk+AYJTttFMQgPeduxtc
	p3Fs3yV+jdM43F187K4rjuFF6LZehnoUtzKCB1U6RH0jT8ZvMcKvVZZQ0Sj8VOo3ssk=
X-Gm-Gg: AZFdTZf16LT0mWkY1gVk6wVgTdqs842IIV4sAz67OyBz5fzRch0uc4dtbRT6X3xK3I4
	xrr91v0d21iww4eoL5//ktmEE/hsIE61BC/bxypKd4AFIqPn/ZUXEODYy+dYZPGehY+CRhZdPvQ
	jT0m9cfXm+4Sx4GPcwmT4LGE71GaJXVoOgxfQMkUD2RilqSHhCbnND5i7F+PIspXtZj5026+Ark
	M4OanoRUnUSVghzW18OdliBxlgK4bJ3Ndck0C0H6UHW+g2TOHGaR5qQsxIel1CTTutpdAGWqAxO
	EddNqn2wEsNzRQ9xF0ihaNfhH2f+Llc5XnlYeUVY3uRvXSnWKrRAiBohpbbs6JEHC2v2bhqRjN2
	8B/0GCgpug4YM5mDwAmIL2zm/mZEJJ7uSHNQYzHQqyMl+Yuhv2VQNPaBXrVVeYsJX3kQAIFeUH7
	U5bOQnFuFWgDo0Tle9Py2n0grZljlzAbWwS6kVQUZ6hCx/eYanBweTV3KpBoN+ez2qGTpL6wf/2
	MlikLFFWmidZP7SZMoW5zID3A4BAPsrE7vcaLP/yrrEPl3BTqLuReviLwderkjWHd83zQn8+AOp
	hBBYPLY9az8vsAvsIHgX4TbDgQy8cU3Oi5G38yYnntBVXM1AuPZFh6LdufGeof8=
X-Received: by 2002:adf:e010:0:20b0:4e3:326d:105f with SMTP id ffacd0b85a97d-4ec1e51c046mr6873254f8f.24.1797592886606;
        Fri, 18 Dec 2026 03:21:26 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm19054371f8f.32.2026.12.18.03.21.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:26 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/5] KVM: arm64: vgic: Fix some minor vgic initialization
 bugs
Date: Fri, 18 Dec 2026 14:21:02 +0300
Message-Id: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02MPQrDMAxGrxI0V2AZE0qvUjpYjpqogxusJBRC7
 l47XTq+7+ftYFJUDG7dDkU2NX3nCnTpIE0xj4I6VAbvfE+erriNmtBkWWcM5KjnwNEFgnqYizz
 1c8rujx/byi9JSzO0BUcT5BJzmlr052oNHMcX94TZjZAAAAA=
X-Change-ID: 20261218-vgic-setup-41016b4ba041
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
 Sascha Bischoff <Sascha.Bischoff@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_032137_518004_56C3EAFF 
X-CRM114-Status: UNSURE (   8.60  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These are minor bugs that affect vgic initialization.  They come
from our formal analysis at Pereq.  I don't think any of them have any
effect on real life, but they're hopefully easy to review.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (5):
      KVM: arm64: vgic-its: Reset ->vgic_its_base on error path
      KVM: arm64: vgic: Don't lower max_vcpus when kvm_vgic_create() fails
      KVM: arm64: vgic-v3: Reject REDIST_REGION after a legacy REDIST address
      KVM: arm64: selftests: Update the mixed REDIST_REGION and REDIST test
      KVM: arm64: vgic-v5: Read the VM id after the init check when saving ISTs

 arch/arm64/kvm/vgic/vgic-init.c               | 13 ++++++++-----
 arch/arm64/kvm/vgic/vgic-its.c                |  2 ++
 arch/arm64/kvm/vgic/vgic-mmio-v3.c            |  2 +-
 arch/arm64/kvm/vgic/vgic-v5.c                 |  4 +++-
 tools/testing/selftests/kvm/arm64/vgic_init.c |  6 ++++++
 5 files changed, 20 insertions(+), 7 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261218-vgic-setup-41016b4ba041

Best regards,
--  
Dan Carpenter <dan@pereq.eu>


