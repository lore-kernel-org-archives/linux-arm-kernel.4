Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9002A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P8AGCEYq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=IpKky8j6;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cgIxdG0O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CWcKMBkYy5jQ+tQO9/tmSwQuASZJW7HrL0gndVdcH8I=; b=P8AGCEYq0qXNv1Pqj/yTH7EMwQ
	HRQbtMhnFjbLNLQRau4vEJ6sCdzTb65W8tY/Tav8lO9Cq25Gd13upc6tGdGBUkDw0tiR/apeGZ/+T
	3Q79hMp/9RcPP5rkQ/eQDh8MzKl+a11UrpSDR4EmOVa3QPHKwnA+0dgUJ9l7gCYNWCXC7UjdRJc1g
	kBzOE6/PPZvA26Yq4Vum+4h3G5Ho9BC065QP/y4bCcdn+P51H12SX85eBc1+LfZ5O5PfPo11SmDhn
	p9FzP/PZw37LgDEEyKpDwpzoNfaM0BCQV+NEQZoYM/bipHxJxlmujNfCvV2cI1btOHlgv9qUAm0Ox
	EzZWCQZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4L8-0000000FmsY-2rbZ;
	Thu, 17 Dec 2026 05:47:42 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4L1-0000000Fmd4-3DAS
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 17 Dec 2026 05:47:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=CWcKMBkYy5jQ+tQO9/tmSwQuASZJW7HrL0gndVdcH8I=; b=IpKky8j6KGwMq6ZSJfSCgGlJ1w
	pVQkPESF4unGqjYp4kO5ZIaesJwhE9J48rgGLzbWspIHman7DyzcJC5lQEq9ojSj6zTbP3kTfQrGa
	/kFQ/yHt1VwZPjmerlnTl8QwJuPsv4a/luhZKcetz/qLy9pNxD71FbJ1HtlRrnR+8CgIbrkVD1fSY
	nypTUEGbq+uvDEhsv7iEQL+dBffhZ43oYearw2/Zxhs/bXvu9u6JFjQ3upuDOq9jkDoxABQa/pp2I
	5n1FTAHphsXpJJw5hR/zwk3n90+Vu0h43jbHSiMKivhqrH6l1TihtC3sdYXTU9NJH4RfBvNZUZc9t
	u+EMqP0Q==;
Received: from mail-dl1-x1246.google.com ([2607:f8b0:4864:20::1246])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4Ky-00000007I7c-2Ncn
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 05:47:34 +0000
Received: by mail-dl1-x1246.google.com with SMTP id a92af1059eb24-1b5d6036854so1038955c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 21:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486448; x=1798091248; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CWcKMBkYy5jQ+tQO9/tmSwQuASZJW7HrL0gndVdcH8I=;
        b=cgIxdG0OMy39tEwwhal8WwrGISYMnNefQKdp4swkAiFKcFsNz82Tl1/V4cILAhv4s6
         ZMijFKIWwLW6om56eNKJiju1Y+MMJb8LkRSKwm5JZF0Pcgq/rQSIsMd7D4ycbzsiTS46
         5Av0tprIBMPUG4yVrA+59Oi0mB0S3rrSV77XGNlvmoQSRw4x7HPT7LWdwE/u/SEZ2/7x
         kuQEEcwGO48wlcyIzHPXBKLHJBqiB6duZKVvxzLYX33v6LGs9o8q59dlCNxAx7xsj7sg
         k2q3rKYaxMAFgrmedTE7VLWLOCK4rkeKnr5glKgfI1VhkKv4BhsR5LAUz267h+BZQWsC
         n27g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486448; x=1798091248;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CWcKMBkYy5jQ+tQO9/tmSwQuASZJW7HrL0gndVdcH8I=;
        b=n3RVVwjMNdcFOiDHf07+9/fwhkQIsr3UXSFCPnbHhqRiUm9b/A/55jI0aNhn97WRu7
         PNjMBGZCBW1nNj45gXRGH5urekbwp4+90pt5WNi/0n8Erpq7uPWMRVWexIxrg3KEdRBH
         yguYjGgXGi2mYmtDlfcg+YQx47VNnke6Cm+vi6beh+ua9LlIgLsrPBsy/i+JmwvKcyJa
         GoX+Au7wrjs9JPdRjKHPb+Mi4Ea5TdXrWgJA1TmqbPxIaYtz2y3Nglo78ZGHfSlsFsIE
         4gpmpwoRKMXy4HMMMZlXSmO5ATWcMyvVn0ECkZLgaOaeTibbctwwLhXsN36p6HP5wPxM
         OSPg==
X-Forwarded-Encrypted: i=1; AL+hErGPhgEgmSH2puleLane/C9tE38jiECYbDK2hWJ1oksEguOsQEKEosSI07oU4Vzyec1CRxAe0gvnnupc+U7wDJMU@lists.infradead.org
X-Gm-Message-State: AB4q+uHwpqvLRqH+6xdSrhVs4JWGTNHj0QWZ31IWif/wwqCgroRlAWwR
	h1ZSfw7o7cOqxkC5H/PmeR7wFCNm5X8pSYG552sVru2+4dmHfSu7LC8tZKqcjaaVaTRhZPVqghm
	E85VJ+HIjVA==
X-Received: from dlgx7-n2.prod.google.com ([2002:a05:701a:ccc7:20b0:1b6:2474:edbf])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:695f:20b0:1b7:8522:1de9
 with SMTP id a92af1059eb24-1bc0a40d5efmr702912c88.7.1797486447189; Wed, 16
 Dec 2026 21:47:27 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:25 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-11-irogers@google.com>
Subject: [RFC PATCH v6 10/15] s390/vdso: Keep function symbols in vDSO
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_054732_820455_113D1F84 
X-CRM114-Status: GOOD (  11.45  )
X-Spam-Score: -7.6 (-------)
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
X-Spam-Status: No, score=-27.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jens Remus <jremus@linux.ibm.com>

Keep all function symbols in the vDSO .symtab for stack trace purposes.
This enables a stack tracer, such as perf, to lookup these function
symbols in addition to those already exported in vDSO .dynsym.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/s390/kernel/vdso/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kernel/vdso/Makefile b/arch/s390/kernel/vdso/Makefile
index 54bcf2984ca1..c8a1760d662a 100644
--- a/arch/s390/kernel/vdso/Makefile
+++ b/arch/s390/kernel/vdso/Makefile
@@ -52,7 +52,7 @@ $(obj)/vdso.so.dbg: $(obj)/vdso.lds $(obj-vdso) $(obj-cvdso) FORCE
 	$(call if_changed,vdso_and_check)
 
 # strip rule for the .so file
-$(obj)/%.so: OBJCOPYFLAGS := -S
+$(obj)/%.so: OBJCOPYFLAGS := -g
 $(obj)/%.so: $(obj)/%.so.dbg FORCE
 	$(call if_changed,objcopy)
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog


