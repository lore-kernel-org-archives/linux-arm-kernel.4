Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984B1606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 05:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M965aUFt;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=WqDZicLn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wJ8uknUV8jQRiynfpn1eZnOoK0t9ZqRa0QXs/OVGm3c=; b=M965aUFtPZhNqy70/oEgiKEYkW
	TL6WQj7bScFwtdmRPsPDL/o7UF1VJanORyZj531u0UA3SWwkGJZe7b5bX+fol32v/oE4jHQsZq8CX
	lAhNAmcBsUemheg/CdXuYZsk0GXkZMpgJzyuhak2iLm/DJ7YnD4oqUQWVi6rFYA48u0ypbIYALgZ9
	aplgvODeBldUr0mi9W/bV68lIiLzyaPj3maWgziNssn2fZuQFjFKaPQvSFZJpiadK5SUefaEtQc8R
	FKlkMN87Xx14WUYw3Up3uwAe/jSjOS87nRbJ9FVn9qpHelcYR8/vR4ZSM+HkLEWcRYW4RD6/LvrAm
	2c+O6DGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbX4L-0000000DvY0-07oL;
	Thu, 10 Dec 2026 05:51:53 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbX4H-0000000DvXJ-2FjT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 05:51:51 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so840572b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 21:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796881905; x=1797486705; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wJ8uknUV8jQRiynfpn1eZnOoK0t9ZqRa0QXs/OVGm3c=;
        b=WqDZicLnSR9aPSDvT6D5Oh7PDwhEaS19YmNukjY53cIFOr21TRGoiGCgDyBoy1AN7H
         m48VZW9caKutak2CofmPGy7OoU6dHdGf2wYOc45GV5VaOxBXkHSQql+ItKABr65EX/zc
         AHdkiKexan9dc+Pokuk/5uwtle+k+yy4QgCjR6uZXBtiKTH6JLkve8kLuUiEP8NhVgF3
         os4zNccrVJdCi1ug+Cc9F5pr7k9Ke3UqdwbHoLSFqpTF1A1812fgrxQVITAqjbGZS9wa
         nekyY2M5JbZXYRsD9AsOORYtqViXwie8IWissgs7q1NqIwHZK53SZEX5bZ3sjamR/bij
         R5uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881905; x=1797486705;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wJ8uknUV8jQRiynfpn1eZnOoK0t9ZqRa0QXs/OVGm3c=;
        b=cMa8cqgB4iKdMVXcLw+6e1clSemaRPtV/soVL8F1/h+4teWmKFMUp5ZgmpjdHY46Xc
         yd5CY4kIW+24wg/oD2UOR/dWeBJ2PgY9sZnIN848M95XdQGxL8HA2N7DyZ1qY3euESH1
         d9oLRkJIKKK7KcwjKGZaHCI/nNQUS3vi6mycZlSbu4Tpmz/TR3empP9Hm8M/WP5kx5hu
         ssVpXL8J8+Q2WzrfmSS35RPz2gEIGk20tfj8P0l8BaaXbOaMzfaIOU4NVq05SGBPlext
         IRRN0k2Kc9zDkzC+tdVUsWUNQTVSGuYUS4TcVxC3Ls2snyld65Nz938h42w6+C/Xjmgv
         7I9Q==
X-Forwarded-Encrypted: i=1; AL+hErGVX2KBK48DVBPB3PD6y/Vw4v1dD0C4XgpBWJHvMYjnZQ+/INj/rcMkjs19MD9Zdx4u9DsSMPF3M+Idw9coZVgp@lists.infradead.org
X-Gm-Message-State: AB4q+uGSrDSPgOZXbcJfNUTLa/hATIYDZdgySzXqXrc+DD+rxaSJxS08
	A1+FcPqgU+E44WOm2n6s4PeBafd+j+6hK49tRiIG1ibaWlvwL9quQofD96bLxvw9R/E=
X-Gm-Gg: AZFdTZdBbmS09f4ZBdOG9+9565klvcsccc7+REnmkKw1iVnBbBYUgPQ+4H7+Pwlycr+
	N+Dqv1mzj56WbrnChGEyHDQMOwY/Vd5L27qb/R06x7DteQ10UmzWgr/b9RzDaeHcVKjDhwtHIvh
	8hkfqt0CWyc+5v+wPe/c3PkonCpVwLvx+tqb3RbOhOlJryagnGfjTcDo7clksJ9JVEOVX/inJvr
	D26qsK5JSoz2dgHI/8hBvqW4Xt+vjtG2JLbAeNfPWZxp1QpsA9eGqPfyKll1UYvDg13ADzlXycM
	R0LxYq/tRWHgbWrQjvqFb+eE4lBhAKGacyxDjYUSEsvH8W5JK4aX2ZqQetVYyhtESu7PqXNLAXA
	sRw+6bOk3ylsImAJPNrk4lx3s8ty/AaeN+AAbMikpwi7PhDhqGO9lT187UTm0R0RZtVuzVxhPcd
	dCizw2L/g8zt1W4THN9WJZdnmM50lQN1QD2cTaG5mvecB3rNrfaSSGS7GEHvVhdS7fyI9yXezpJ
	bg6p9bjovF7I6+9IwB082NNCgFZx4sNu3juEAKOL2QoZEiPbg3rdatQDDGOHxPs8auRgQhHpiYV
	IdYcfza/+t9Bh8DT1C25L9FWX8q11vEk7OfcKRMkCnvT+XeZnBk/nRZ12JPKHcsF5sk=
X-Received: by 2002:a05:6a00:1741:b0:8e1:d974:cd9c with SMTP id d2e1a72fcca58-8e4fc477376mr4900334b3a.44.1796881905010;
        Wed, 09 Dec 2026 21:51:45 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.242])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm2724772b3a.5.2026.12.09.21.51.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 21:51:42 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: atish.patra@linux.dev,
	anup@brainfault.org,
	will@kernel.org,
	mark.rutland@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	thecharlesjenkins@gmail.com,
	linux-riscv@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH] drivers/perf: riscv: Fix crash after PMU driver unbind/rebind
Date: Thu, 10 Dec 2026 13:50:41 +0800
Message-Id: <20261210055041.60488-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_215149_754897_E32B919B 
X-CRM114-Status: UNSURE (   8.45  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After unbinding the riscv-pmu-sbi driver and attempting to bind it again
through sysfs, a subsequent perf_event_open() dereferences NULL in
pmu_sbi_ctr_get_width().

The built-in driver initializes a single PMU at boot and has no remove
callback. Unbinding therefore leaves the original PMU registered.
Rebinding fails with -EEXIST, and the probe failure path frees and clears
the global pmu_ctr_list still used by the original PMU.

CPU PMU drivers generally do not need manual binding or unbinding. Set
suppress_bind_attrs to disable these sysfs interfaces.

Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU extension")
Cc: stable@vger.kernel.org
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 1 +
 1 file changed, 1 insertion(+)

--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1587,6 +1587,7 @@
 	.probe		= pmu_sbi_device_probe,
 	.driver		= {
 		.name	= RISCV_PMU_SBI_PDEV_NAME,
+		.suppress_bind_attrs = true,
 	},
 };
 

