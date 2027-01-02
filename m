Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30CF606A683
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 06:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KB8jZQ4A;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwomtcPu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5dOBjNXCPVMJHQhLJ353a1FVh127C8pt+wpUcRMvt4s=; b=KB8jZQ4AheOqD+
	QscPyA4SumPyuJXPVrzQJ4aSoNXBWViO7M4bieR7f76GddJk77LeVRcXcka18No7NZxhl4xCmfk81
	TrZgM/9aa/ZB95KIESUvO0QQWr017PMMy8B6KYq59NMyVGIakSWarxiBGdx8h9am82qnJZyUDgXkn
	bao2LRtpM10FVa6IHq971jxOEbWdQR9Q6QWVxw1sbhF+K+crW2werAxs7P7Lg6Dvy9PJUS0n/BeGv
	Jt+iJZhkmjZwp3wNAXP8wVN2Oz4YGqc4X/MXwZ5g/qOf4n4bXwHSkvQMJvacWZqDgFpDkR2MdIsni
	R2m7wz9V4rG6CQMk8N7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjse7-00000002B2r-31vZ;
	Sat, 02 Jan 2027 06:31:19 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjse5-00000002B2B-0Ha6
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 06:31:18 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so37651095e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 22:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798871475; x=1799476275; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dOBjNXCPVMJHQhLJ353a1FVh127C8pt+wpUcRMvt4s=;
        b=VwomtcPuhJDFiLoxHU3t1cWt+nDNKq9yZb0Jbae+Moia8fixH0DuQV1AAMQKhZwVKa
         FGo2JWGNNL6Kcoota30oqIkpYUVygWR295vjqO67nYgbBvwLQENtqL0Ss4oWOWYTY3Yk
         5hWLGE//Uo57p0d7wNhfVaUvrnarThRJqXfKOc3znwpqR+54LN6wgZd4jMmsY+qmYhcO
         AcNoGDFGjaJDNS8MRus70HP9M8qv6l8WRaJKAJlfFb25sXfyApt7IktDPwmfPb7hXhDq
         92ojE4vUdyYeG1fz3xFc84jkmhOr1nrJf2vRCb9FCqVL0ZASUkbxB0x+4H3YTRzUhq6E
         2Tmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798871475; x=1799476275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5dOBjNXCPVMJHQhLJ353a1FVh127C8pt+wpUcRMvt4s=;
        b=PMJ363h9vmHaZMrs7GRRRKlz3wBpAKZSQOQRQOHkqECHJtlfS4QC5j1/a3XJ0VZuLd
         fMkUBJeiig32B7JSTG9epl8MKlfJL42S9ossjd7sK8rDAx9fmCMIBLvMx1dCXCyUPK9L
         nWPoJKsorio5SUyZTf3nTqQ8CKhxNaXfU671YPct8wISlnqnIR6ryuvy9GUGCQ+89Z80
         phTkW7CwBJKIQeNtCAI9cF2SA2tSss5Qqbs7oy9ZIn9fRj7vm/Itwei4p+CuceBihtX7
         E91+ZzZRybwrkZyhLuj8g9llWxQDg4e2QzGVMepsUqxUxKMgtul8FfLhBGu4yhKPtAxZ
         21vA==
X-Forwarded-Encrypted: i=1; AL+hErEi6NeqxCDxBXsvRQFs6qqtjx9HHvm6yJcun8x87PeLiNBSxS+ptENbvtme6VsqNG8f6/c9wgoR4o3VfR+Mjzmi@lists.infradead.org
X-Gm-Message-State: AB4q+uE74rcrOYLLtPGDPmFCr2iUzJLodO3Oiqt931u1S7VIUv39dne5
	UBi+419kSs7s6Zw6MxoT4zvzfsrXJ4FYJW0mgbEt0kcRuCl4gWOGKz/N
X-Gm-Gg: AZFdTZc03t8Spxf015MUjviumr36gHdHerXCulJiH/oNIR64HX9HYHy5Z3P5NvC1GDE
	dYpm1aMQGnqGqcUc4c4BVdzhzDnKLFrejKryVNA50Bj+dogf1f/fYju0qto+3Kvc8y5Z3KUKwq9
	JX6l5VHWdi795H8BAUv5TaACCwZsd8pQz+EGhMGc54rFlr34Mjr57RJHk43HzGbPgSjha8dn791
	8OgXD1NVRepKWZlDg3mE0zdnVL/MCU0PIVHArXPooBXEaP9dEG7k+/znUMqQrl1Q4U/nrX1qErh
	mDNV1vbOa03XP1CF9YkSAjYPDfiD3gaqw49aZTy1ng0UwqJ8YIjQJNK5z+e1hE0Ga9yIw7uvxYH
	js8M7JKvC4oldCSqK8N5YltQX0FYxheWTLiBb8H+FmUTYnGxfjQ7LwgOGgGdqzvic+7liz4FFe1
	PEOEwf0SRlb3x4PlNTD5FsxFTKfIvcnkpjF6CIaZzKHJ47oUSmCxDZePxxDqN1lxBEzlTU69CVg
	b20W9qj2rrfpBot7HCpkdIe9FANihdz9O8gWmEgMDNYTzW3E2NikwKsYzvUovaYH3gHGb+IvgRS
	8p4T6emqt1FZQzW7LXhTHbWdIFjQY6Aa+6yRYzzrsUW8J5UTkvZmanwrR90HN/COEnvoi7ZSRqf
	+XYVBy3I+fs6eUg==
X-Received: by 2002:a05:600c:8b85:b0:4bf:320e:f87 with SMTP id 5b1f17b1804b1-4bf320e1018mr320424285e9.11.1798871474823;
        Fri, 01 Jan 2027 22:31:14 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm772090545e9.5.2027.01.01.22.31.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:31:14 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: sashiko-bot@kernel.org,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseebashraf091@gmail.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	haseeb.ashraf@siemens.com,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 2/4] KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
Date: Sat,  2 Jan 2027 11:31:05 +0500
Message-ID: <20270102063105.319632-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-292613@kernel.org>
References: <sashiko-outbox-292613@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_223117_193014_DD0EDB23 
X-CRM114-Status: GOOD (  11.09  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The repeated offset read, the trap comment and Kconfig wording and the
addition wrap will be fixed in v4. On the other three:

> Does CNTHCTL_EL2.EL1TVT trap an EL0 vtimer access ahead of EL1?

No, with HCR_EL2.TGE == 0, as for KVM guests. Arm ARM DDI 0487 N.a,
CNTV_CTL_EL0 (D24.10.25), MRS access, PDF page 11692:

  elsif EffectivelyAtEL0NotInHost() then
      if CNTKCTL_EL1().EL0VTEN == '0' then
          AArch64_SystemAccessTraptoEL1orEL2(0x18);
      elsif EL2Enabled() && IsFeatureImplemented(FEAT_ECV) &&
            CNTHCTL_EL2().EL1TVT == '1' then      (wrapped here)
          AArch64_SystemAccessTrap(EL2, 0x18);

CNTV_CVAL_EL0 (page 11696) and CNTV_TVAL_EL0 (page 11700) check them in
the same order, and the EL1TVT description says the registers are
trapped to EL2 "unless they are trapped by CNTKCTL_EL1.EL0VTEN"
(CNTHCTL_EL2, D24.10.2, pages 11584 and 11592). The trap helper sends
the EL0 trap to EL1, or to EL2 only if HCR_EL2.TGE is 1 (page 16414).
The exception priorities agree (D1.4.5.6, rule RZFGJP): a configurable
trap routed to EL1 (or to EL2 when HCR_EL2.TGE is 1) is priority 22
(page 7400), and a CNTHCTL_EL2 trap to EL2 is priority 26 (page 7401,
"CNTHCTL_EL2: Any setting").

> Does CNTHCTL_EL2.EL1TVT trap unhandled AArch32 CNTV_* on AC04?

The architecture does trap them (D24.10.2, page 11584): "In AArch32
state, MRC and MCR accesses to the following registers are trapped to
EL2 ...: CNTV_CTL, CNTV_CVAL, CNTV_TVAL". But the capability only
matches AmpereOne (MIDR_AMPERE1A r0p0). On that CPU (MIDR_EL1
0xc00fac40) ID_AA64PFR0_EL1 reads 0x0001000000110011, so EL0 and EL1
are both 0b0001: "EL0 can be executed in AArch64 state only" (D24.2.94,
page 9536). There are no AArch32 guests or compat tasks on these CPUs
whose accesses could be trapped.

> Are EL1TVT/EL1TVCT RES0 or inactive with HCR_EL2.E2H == 0 or
> ID_AA64MMFR0_EL1.ECV == 0?

Both fields are defined in both layouts of CNTHCTL_EL2, the E2H1
variant (page 11581) and the E2H0 variant (page 11589): "EL1TVT, bit
[13] When FEAT_ECV is implemented: ..." and "EL1TVCT, bit [14] When
FEAT_ECV is implemented: ..." (pages 11583 to 11584 and 11591 to
11592). So nVHE (E2H == 0) is covered. They do need FEAT_ECV, which
AmpereOne implements, and the control "applies regardless of the value
of the CNTHCTL_EL2.ECV bit" (page 11584).

