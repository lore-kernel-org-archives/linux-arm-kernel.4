Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A5D606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zaIidfwV;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BZJdNbpK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/trIjN5DnYyjpZsImjfDCW4fP2cuI8LESVFxOgHZE8Q=; b=zaIidfwVm+vpg6
	GfZLfBKv82rjB7p4MLl9fd773T21yMAB7UHhVXg/LrMJhmC6Qve9d32fL8NOzh2VkQzqC44jEFJPi
	iElSG72piUOJPjsyom8LjBZ8UfgNvsdxx6cDFcfC+j4qba1JOad4D5Y4svPNQC8bzB/CzXkCkEE8z
	Onzmo0T3hneIuS7k0Ll6zOJEKA55RDA0vrc/P/BAINumCC+ZvDspkYewk2gEr0WgjfsiI0i3bV9Vj
	541/f0ifGpm07/a7Tw5cNXadcCYTgkCw5390fR2M0oYIFe7dgUCrtXFYl6samg8ipZDpY3SIqEwK8
	xeHEHCeCRPSogQ8gND/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeW2y-000000028sV-2cC0;
	Fri, 18 Dec 2026 11:22:49 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeW1p-000000028d5-31Qg
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:21:48 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso16984595e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 03:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592896; x=1798197696; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/trIjN5DnYyjpZsImjfDCW4fP2cuI8LESVFxOgHZE8Q=;
        b=BZJdNbpKI5OA1Ya4ZBFE5A2vTmx53WVMT9kuYTQZ+V2qeX1R5xsuK8CMKrXf0FzuHQ
         9w05pPPKl1Nx+DLmLI3yQnBjqkaIP8uw55hqX1sBEufYJPRyBcbQOF9d00EDae5uHgJC
         W2YZ3euGm3SxqUhGPlY/7hMuq7z45gu7HSePcj7u2ZNtORgfgfCHkY/2T7hcLLgG9FI0
         15lq9Huakr4iQMPlL6PfUW2qZziGFKpRf4HVFrIe1JpsPlMzY07tBhvSqTNIYPZk1R8z
         C3vge2d6YPE4zj4GS7lPpyvQgvvTQPF+1WjVnslNyCw34KJdEQZXt7Pk6VflPIHHQ63G
         T2cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592896; x=1798197696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/trIjN5DnYyjpZsImjfDCW4fP2cuI8LESVFxOgHZE8Q=;
        b=gFnQXWiiocx6yXwUlF89eiT6oZt4R2KzB/N6ST5ysHVrSKarFWCWFzbKaduc+Wfuou
         arEhuBibHJ6DN7yIH2xHYvncgL0SRhVNkrfSMeB4JzsPtI31kIHMHvhyrQQM7RnCKbQR
         Mnaf8DZ03mIJoTdqPsBqCQlj2jdpz6/jLZvzFeuTK0qABp0yGGvmquYQHy9zBBzHzPih
         ANlC9p/6QMK8kXkjgv5YniUmghAzIiMH7dXl61nhtfgx64l7zCWLx0qwTORqPj/137R3
         3RsonaRBu03W8RFw54ywhZMB9ryBYjA0gC8WJM4FmNGbnRwBO0W4z5WlO8LvdP2q54Fm
         PNcQ==
X-Forwarded-Encrypted: i=1; AL+hErHrjLW+XwbgyOFnDk8sBDn75ItNcoRavCrpLrkuvQV8DYgLVfKlEqoCqLf1eFPSaW5qAfTO1qDNMQEIRl23bKLG@lists.infradead.org
X-Gm-Message-State: AB4q+uHfMuBLXZsDVFr0gkozjq+mgRmMMXM3J31KBU6ZmGV9Dh+N9Hg0
	kFiyupWYoIUO0ZbaFrVaryb2m74p9uhHN5RID3Bbi32QheQHHIeDL/pju+a/2zH7srY=
X-Gm-Gg: AZFdTZfdGK6Ct7rwvV2jFCh3IjKGin3t52SlXPNLtKPL7fgVB5rib4vjXmCL7MTEn9x
	drIvcxtX3UYti2nZm0a4mTLwEO+Fc98r5B7UYOV0nPvydQ45ZXhju0mAMyWGQrUC13Bi82fybDV
	Eb2u7W299kPzP+HTeBq6eYAWHV9FcmhQuTRvUyYAQ1E9OJ1J8vi3O0r1mMcbE+WqZkByAB+kNKA
	Ke6/CcUjkZDKgGQtdM5XPyH9IeTNCat9nfNLOQXj05xbltfSbxkDLd7SegtuYyWtnBmsudNw7Jk
	Lr5G0FQ7OgzhI4CjBSrK8LRnAzItGi+K268ITjjmjUCKqYsHEPcIDWnlMSwM60yejRHvkEvkU1r
	pmhp4bM2ZAHt10ePlIlClclO3poV3AFcyMzBf16T6WyYkCmPGVrGl48AaZEQX1+dBhN+nNDnP+X
	fSD3fqvXQUHMeZ9HC1Bcq0eGxJffYp6q6O16RRoxYxjXjY3Ig8YkyBZ5NEPBhP6TppbuJJ9LzSm
	+YH+T9k/dFqtiWmV02GBwcP9RVvQ9mJ1Dxp9BDLX8IRl12ViATWgRAe5HBvv1UFkLuwKVKWSF91
	X5hnB9t/Q/KPyLU7Bhg6ktedMgV/rSu/RwXiowMvaw==
X-Received: by 2002:a05:600c:8b27:b0:4bd:957a:b3cc with SMTP id 5b1f17b1804b1-4bda5f6955amr29491115e9.30.1797592895728;
        Fri, 18 Dec 2026 03:21:35 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm356115615e9.2.2026.12.18.03.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:35 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:05 +0300
Subject: [PATCH 3/5] KVM: arm64: vgic-v3: Reject REDIST_REGION after a
 legacy REDIST address
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vgic-setup-v1-3-b4fac7ab895f@pereq.eu>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
In-Reply-To: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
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
X-CRM114-CacheID: sfid-20261218_032137_865602_501B90F1 
X-CRM114-Status: GOOD (  16.23  )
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

A VMM places the GICv3 redistributors in one of two ways:

Old: KVM_VGIC_V3_ADDR_TYPE_REDIST
New: KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION

They are described in Documentation/virt/kvm/devices/arm-vgic-v3.rst.
It is not allowed to use both ways and vgic_v3_alloc_redist_region() has
a check to enforce this but it is not strict enough.

	/* Don't mix single region and discrete redist regions */
	if (!count && rdreg->count)
		return -EINVAL;

For the old style REDIST, count is zero, and for the new style
REDIST_REGION, count is non-zero.  The rdreg is the region the VMM
registered before this one.  The check rejects a REDIST registered
after a REDIST_REGION.  (Really, only one REDIST is allowed and the
next if statement rejects a REDIST registered after anything).  But
what the check leaves out is that a VMM could register a REDIST first
and then REDIST_REGIONs after that.

Add another clause to the if statement to reject REDIST_REGIONs
registered after a REDIST.  "(count && !rdreg->count)".

No VMMs actually do this so this doesn't have any effect on real life.
It's just a correctness issue.

Fixes: d9b201e99c61 ("KVM: arm64: vgic-v3: Fix some error codes when setting RDIST base")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/vgic/vgic-mmio-v3.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/vgic/vgic-mmio-v3.c b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
index 02292f8e0b43..2c65aeeca516 100644
--- a/arch/arm64/kvm/vgic/vgic-mmio-v3.c
+++ b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
@@ -934,7 +934,7 @@ static int vgic_v3_alloc_redist_region(struct kvm *kvm, uint32_t index,
 					struct vgic_redist_region, list);
 
 		/* Don't mix single region and discrete redist regions */
-		if (!count && rdreg->count)
+		if ((!count && rdreg->count) || (count && !rdreg->count))
 			return -EINVAL;
 
 		if (!count)

-- 
2.53.0


