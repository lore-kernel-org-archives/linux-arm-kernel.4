Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C233A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v8SIE+AF;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PUe1f4/X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AGJPXwLJkTl6R73dhr4zlsyaefoqX3TVI1RKbzljMac=; b=v8SIE+AFNnuCpV7FmwDX4swX/j
	IFtRdiG8jbliTIrc1n68j+ybJaxYyR6iPKL48orHpbsr8LI8HtzWbNfeGehSMwIOGpvxznZTUExB5
	v1XPAFkmOLsagZ8Z6BZ5QlnMwgVciOg3QV31uccA9yZfbUJfan3sOEV5LI4fZ4tT1NIvdqRWYkI+3
	YVRr3q/+uc3RReKIRnOKyI3OA0/ybUDG0Zs+mqeIi9pPdLzgfrOREYV3N4fxnlSArQmystidZLedk
	g5zwM78ODwFdNYmRYVRl9p7tOk37fcHWeqTQB/YX2rAWigmNA20yy3M8huXE+fNwp2IULIp1XaDGK
	wwphXQ0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5IO-00000001fHF-2JLW;
	Fri, 11 Dec 2026 18:24:40 +0000
Received: from mail-oi1-x248.google.com ([2607:f8b0:4864:20::248])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5H8-00000001dhr-0qSo
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:23:34 +0000
Received: by mail-oi1-x248.google.com with SMTP id 5614622812f47-57f046962e9so973417b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013401; x=1797618201; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AGJPXwLJkTl6R73dhr4zlsyaefoqX3TVI1RKbzljMac=;
        b=PUe1f4/XK9OcBjzVjvba7pIz5vnFM9nnrNAUhtlOKeCvl4EWnKXFmtQX12HvQ9WZwZ
         JBWSW0DFKrwWz2cgLL+PEB1qwExlsxoyJgdxDpEKAOBzsQI7QUtT7eSqqPJebioXYop9
         ggP1C0+V6aT7L9I01JAvjEhMvLS4lOFMfy7fC/EmUw4eivK1RWSsQ6Z3nthfICdAup2B
         Vd1rABhVpYLxy7dlLV23qFLEhLQdCqQCAS8fVAmwK+rgmsU7nrifhIDHktGEfSJMZR6w
         q7+OILSuObqFMDuEjWQZRdrzwPbUqH0CjQGIHt+P9b2hblXX2mE09f/k0//CyNGu1IXT
         7xOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013401; x=1797618201;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AGJPXwLJkTl6R73dhr4zlsyaefoqX3TVI1RKbzljMac=;
        b=ASDWTvFOG6VHJMFmymOR6wZ7Dc7Ogyer9Nc4K5JZ+iKSk9tGdoWZfk7KzZfdfJz8HY
         0A7BV5at26wELAGUSqbBqrUdGx0xrGeDXsW9wR11cRRav9ydVGFGfvs1Ci1G+w8OhklK
         xhFD0j/BPiSjaSirvIzuqsdxmAqzuIO432agkKdHnfh9uarQgB6k8u0y3L6uiB+iUtsv
         t26OnG+ehuq3LgqOiBmN1zVd9DTlDXK2LeyA+3GGG7fuHzumjK6bbCABfsXjHQYWbgUl
         kmPtpyOCE20OYgw/NWZ6YZtZvBr30ioBfACnRjAiqm0IQYr9wazSDA0CbBxKEnTkZFfy
         /idQ==
X-Forwarded-Encrypted: i=1; AL+hErFpJvxhr36ff6haWZ6z4eoSoaYCOEcCuz+a2N8RIGqcFHKIQ2M6rp838HDCQo05P+6pMNhtuhIyj/OSt7A1DjKm@lists.infradead.org
X-Gm-Message-State: APuU4Z8peBcrYOCRu5TewdDJAnIG8jXMnoQdXnd6HIbn254daoYjLi9g
	Sao9kjWFf+pWwS3+tyC2b2EqJut+4s3A1KZ++oVOK5hZKYCQkz67HI+FZD6MmRD5Gl/QkE/UWy1
	CHfTBc2HvFRjIdbIcYBV+W345BQ==
X-Received: from jagd12-n1.prod.google.com ([2002:a05:6639:c:10b0:61a:c6d0:40f4])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3092:b0:4f5:eaac:5151 with SMTP id 5614622812f47-57fc6337315mr4099980b6e.39.1797013400672;
 Fri, 11 Dec 2026 10:23:20 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:37 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-31-coltonlewis@google.com>
Subject: [PATCH v11 30/31] KVM: selftests: Add find_bit to KVM library
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_102322_270951_4614FE69 
X-CRM114-Status: GOOD (  13.32  )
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add lib/find_bit.c to the KVM selftests build using the same wrapper
pattern as lib/rbtree.c so selftests that depend on find_bit helpers
link cleanly when built standalone.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 tools/testing/selftests/kvm/Makefile.kvm   | 1 +
 tools/testing/selftests/kvm/lib/find_bit.c | 2 ++
 2 files changed, 3 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/lib/find_bit.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 283c59d7649c6..c1b6632c13061 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -5,6 +5,7 @@ all:
 
 LIBKVM += lib/assert.c
 LIBKVM += lib/elf.c
+LIBKVM += lib/find_bit.c
 LIBKVM += lib/guest_modes.c
 LIBKVM += lib/kvm_util.c
 LIBKVM += lib/lru_gen_util.c
diff --git a/tools/testing/selftests/kvm/lib/find_bit.c b/tools/testing/selftests/kvm/lib/find_bit.c
new file mode 100644
index 0000000000000..5534248c663f7
--- /dev/null
+++ b/tools/testing/selftests/kvm/lib/find_bit.c
@@ -0,0 +1,2 @@
+// SPDX-License-Identifier: GPL-2.0
+#include "../../../../lib/find_bit.c"
-- 
2.56.1.987.g2ec0ab4260-goog


