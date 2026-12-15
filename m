Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4366E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YqfcGdL8;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=C/c91C2m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=X+u87euJWlSCWM04zFig1VN5FJpRiSIprjyXDB2cw6Y=; b=YqfcGdL867OMFhW6vpfyrlvHzT
	gKB8xNfadtYhgYbmAwEKJYWB21HmHTlqfqWOKuE0G2+TF9zj5rZCKd5PFAolvkDKeLOBYSS+Czkgu
	fL8pXeNyLAk8abV9NCRi0oY+RU/ItmLbzWxIYv2xOHY5URAXZEnOxnaktfm3HbhDlOOgpJk1WnQ53
	U0Tu0jlUi1LTyszPzRXdkGp22vk12C/iA1MUldofDtnV9nhkL69sHu1HNG16sZm+0zDaWJ8xYSGBt
	CfCTy42usqtst/Uv9vKJ6uwmM7b6Y2XV8EuW1Q6eFXB7ejjCSQIUgIPTzsvZ+gwH811RloDvLf+Ns
	DzlgJU9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRCq-0000000AOn5-0tHv;
	Tue, 15 Dec 2026 12:00:32 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRCj-0000000AOiI-2OSa
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:00:28 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso6258615e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797336022; x=1797940822; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X+u87euJWlSCWM04zFig1VN5FJpRiSIprjyXDB2cw6Y=;
        b=C/c91C2mRCcSRSOr+dia0SfHVQEMg7UiH4dJXr+XrdmimxI/A3faJC+15WQSVn3MNB
         X3Q/ftMh7JnH25YxsRlzHUHcS24S9BXkVtNLQOEEyC0bcZ2vHYjTr1bbJ2bHTLbipL/R
         NQgI6M4GxO5dhrTEHKftndK3J/Ots4iE77omVduWh160OHk/CfffORuuvnhwX+UOGN+Y
         VpJlf+LfVaHnvlKO+asTLwaa4zsIDhsgYl9M8mDVbfiYFIBck9rPRCvgc12IR9fvo5qX
         Ki3XEfd+Kd/imdhEH+eS09v1GNvGu1Wh4Te+FbsSO7FaOvXtR4h8DX+HnU6pv52O6d6e
         vs/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336022; x=1797940822;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X+u87euJWlSCWM04zFig1VN5FJpRiSIprjyXDB2cw6Y=;
        b=HP5gnqPXr6yOCQtzC+DIrSpLodbL6mUu1A4x+9gZdpr7Uzwqlpr/5ESibhAdkRtRIP
         6oUvfF2nkiE7XTWYtxEllEpBN47I3gbqKM4c6j3QTjBa0ed1KO7XWTzIRtnhQ6jkbKuO
         /GF1qczoZMSUQKFNDGiLLsjuQiw45ERl+H1R5W9R53OX8MfoBtcsc6DD2kxmmHFD6Rz8
         L6AVj5Q6U1FYEGBbqCOkw51d8yostxvA09/8DaKHgQo5liwDQ+a4G8PI8jivQ4q+E1eU
         Xrrc6MokOKPv/OckcAml9iCwg7SRcRWtfV3KdLOyi5OXUDdhbW8q513peiFSDM/CLZQ/
         aMMA==
X-Forwarded-Encrypted: i=1; AL+hErGWz0RQDLKma8W8lftElTr9oIejp2LU3YA0ZRngUkp1KO4I0aBdMjLRbezqXEWTGtkCBkdmSd4pIdl3rtAAj83I@lists.infradead.org
X-Gm-Message-State: AB4q+uHlGpG+5tUlGZnn2whygXUnmTG9MuTD9cgM4bW9vqGfmB7tMnFb
	DN9NvAAwZT+/XFAaXK3upX7BMBXuRJgAK+ImmX5LPRvA2L4PvrLzgDWWZvGZsIEHa2E=
X-Gm-Gg: AZFdTZe9735Ad0GYDHnX90Fty+s8pKSdDbqdZWtKMympOxWhb9DRZR2mLagaegs4OBl
	sprVGcrirm9f5HnjMZVJiqpEhgweF5DaX3ZuKPGctgizuggrCLPOO7SApiagfMH9ZNbNXPyEovZ
	s9tXFJCSWVJ7upprSQGfiIWez+8zdsab4A7nt35hXPJcbT6S4H+IDGwxy/Erhziju/WTZl9S6pI
	gKwl1hf7NhN7F/7vKm6V5AlEbJtLvHlHlszCPfdn+cDAuaYbAG0mlZ4H7EkjR4Xe5JQu85JrLVd
	Y3La3uTflWDeWPtXiMGmzPJ7doSx0OH5Cd1z7x91JfYUhDMYv6v2N+Pi0sUpx6ctDbRDB755fVd
	p5hU+85WNe6k+5QrgHMKc7p4bVQ/DaQ5Kefj4a7qlhAaZv5Qf6CNvj4aSOm3TGCIyU6z7B8NusM
	FQlOFXp3H6YcG/XSoP1VkFrpO/4H0UPRa+MsG5WCE4lVpjzNJyhmVxVcvCkHydO1mOU0lYATI6v
	lpIv7y0dzorTko8zyapyfVKtOpFu7qiUA2QPqUBnsJa/aqChJy5xVvHQpiligr2hgyO3Grln9ZP
	OJBljwrk2tDxgXjSoLSDwSqiNpofLnzhq/suPCyh+A==
X-Received: by 2002:a05:600c:c172:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bd8c1cf282mr34537525e9.6.1797336021782;
        Tue, 15 Dec 2026 04:00:21 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaeaasm41227155e9.10.2026.12.15.04.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:00:21 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/2] KVM: arm64: nv: Fix a race in stage-2 TLBIs
Date: Tue, 15 Dec 2026 15:00:13 +0300
Message-Id: <20261215-s2-fill-race_send_v2-v1-0-0f8d4bef3e4d@pereq.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22MywrCMBBFf6XM2oFmJIr+ikjJY2JHSpRMLULpv
 5vo1uW5nHtWUC7CCuduhcKLqDxyBbPrIIwu3xglVgbq6WCot6iESaYJiws8KOc4LIQhkjN7Ph2
 TtVCvz8JJ3t/s5fpjffk7h7m1muGdMvrichjb9LfaHNi2D4bSw06kAAAA
X-Change-ID: 20261205-s2-fill-race_send_v2-cd2a13e97f55
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_040025_672090_A01AD3D3 
X-CRM114-Status: UNSURE (   7.74  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pereq found a race in nested virt TLBI.  Fix the race and add a selftest.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (2):
      KVM: arm64: nv: Make a shadow stage-2 fault retry after a stage-2 TLBI
      KVM: arm64: selftests: Race a stage-2 TLBI with a shadow stage-2 fault

 arch/arm64/kvm/mmu.c                               |  38 +-
 tools/testing/selftests/kvm/Makefile.kvm           |   1 +
 .../selftests/kvm/arm64/nv_s2_fill_race_test.c     | 567 +++++++++++++++++++++
 3 files changed, 593 insertions(+), 13 deletions(-)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261205-s2-fill-race_send_v2-cd2a13e97f55

Best regards,
--  
Dan Carpenter <dan@pereq.eu>


