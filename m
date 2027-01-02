Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14D5606A684
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 06:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IRVnnd9G;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYjhkNef
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DeJqV25DDy/+yJd/N2ivsL/EjItVZ6zSPTxtP7msWY8=; b=IRVnnd9GBXJ8uE
	H2r/6GXRRQxxEGDHkRat9G3waq9QBCE/aPY1kDkLSEmhgqMobkYJOlmmpVFyGdzqZCnXflabnDO5F
	fcuX05TYNpO68YLURheGzqNOl1TMNGXJFAX2KCiEY4N8H3oBWTb5VhDPzHpzdeWTGy9By8RGtkUwo
	ANcSVeaOp2M6CCkJgnCbwPMbfGlHghXvPEiWEIibwU1zaqQacfAv+b2K4H5UOab+XZj4wvoSDwFWt
	fvKgvlPiP1fSHgUEBPbE/4XD/G2fq6aq/H5wNLBqtwm5BA9dpxgn7+6E7E0k+w+5+opt4jVT+GdhS
	Ua4hyqVPETsryLF/I3SQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjseW-00000002B5R-3aWo;
	Sat, 02 Jan 2027 06:31:44 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjseU-00000002B4d-09u3
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 06:31:43 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4f221208dadso203047f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 22:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798871500; x=1799476300; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DeJqV25DDy/+yJd/N2ivsL/EjItVZ6zSPTxtP7msWY8=;
        b=FYjhkNefE1din3fZtBjDon0hhAXFoPqbhM6+HpT4PyrVBhmi9bgpAxLDkEYGlerwmE
         6Ih6TTb+0s2jv0D3FQFRvF9Znv7rnDyYSrd6hWlxgKZoZyp4ZIR/bEWzCVaws+2LuhOZ
         JLBQ0rNac6xU4z7UkEOcLR475nXdHWneSUvLbqe1pmMmfgXsvH5+XOs1VwX6Xx1PAgjM
         RJQrmvOFTtyeK6LdCiOIPr9ty/MvXW+fokpHT2oJCbPYJ16IAclYrumkcNNZlOZiSTZ5
         lwgmd7oT/79eacQIkHok6X1+dlohTl11gU3BKQ52MyAGbCD4uPRD8/0f09UJiyeawkdj
         RiCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798871500; x=1799476300;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DeJqV25DDy/+yJd/N2ivsL/EjItVZ6zSPTxtP7msWY8=;
        b=JYtCDatnbTSECZp2I1QASTDEh07BvP/HrxUENlCkghU+fnIFQ0Dwzhllp4QsrejFb0
         Fc/4YOYl2rTgFI4PIwjm3R0Uy0d3R9wYx9K6dFfd/0QiTWyDr/NQAg+T1HztTzqPLAjC
         X9ctpkx354avoEctmmTtA+g7Gn0emyOU9Zyuz9ZfIzXH5ceO0fr9C9MV5aLC52kZfwSL
         kRBId2b2WTc/5scDF9yeCr7COULcfPG0qbVQpkM2aO4aMhzjv6mLvvSDJj7o5MgPE8xU
         ZB07kURZS2k5aR1xkemMsAwR/9yTI3sP39TI7tk6IEFZtM5xgKMb1s1gQr3PAkC5VH1S
         SY+g==
X-Forwarded-Encrypted: i=1; AL+hErGIUBpE8Sb1TlNdKlkIpfcxJAE91Sj5dbb2ABRn2Q79FQr5XM+cnRQyapsOrhmfcXS1UWVpqhPdPlXRtFmT+J0Z@lists.infradead.org
X-Gm-Message-State: AB4q+uFzpv3FyOv3+icWgQ3ggLELBbOosqeLcTHzprRIvEUgIYzCb5gA
	2L3bvSFTCaEmUZz5Zi8tMCK0qzGb2KRFVPmz+KqYVJDdxoE3xU7gsPCf
X-Gm-Gg: AZFdTZcgckOovVUTI5Wqx7mTw1hoVPVhZwil5pBkul9RZ0X6uA4eJoNuiOrsSs8xpbZ
	eFdeVFIvhxj9E8GcvUGPfaVovzJztOCY9uhuOEPuDgvum2pJfdWRSK9+4Q7gEzoxr1UPoIvFNMt
	taksBMOEHnep7l9AL6F6Dp7dZW7LX+b6ciIWpttxsqShw7XJKZhkISGL1KWRCdGv0qOnkwXnfq7
	wzuOSWniw4UImDpBGKH7AwD4TLM7BjZXcPXEgBDWwYzQPoU1rF5B0wEsBtQWBGI6mZHuWpb4H4j
	GYLwwOm7achyfnXr+eFWTSedcHHO7TSBAchfX0zJQVB4LdCL0pjOO6b00IcSGF8WAG5sF2ZFpzt
	dzFQJ1YmYSFgoO0+Trsk6nmNIWY38t9wChKxHuZLj3TjtBbH75jdzxbhY/LC3ulX7+n0koPeRc+
	vueDK+Y2Cc+p/mF9zRq1LBTfsju9HLfLbUFlIdZQFcfSMDw+2oEjOwzy0pHUsZ12j1XoB/r4eM+
	Kw+4fW0xPk4ltW9eNISgI3ZMW0lxbFBYUYZYY+sbPyCdgP0ZrPoAGyGItd7sKmlvCG7Lnlwbw4h
	8d7KVaZs7tYML656mERsUMGU7qDiR4dcLcJDJSsqqLpu29qt2ZG7RrttOEro+ptuxvse/daZm9I
	8wthxrNwGmUVJJQ==
X-Received: by 2002:a5d:64c9:0:b0:4f0:42fa:8b5a with SMTP id ffacd0b85a97d-4f042fa8e31mr49081147f8f.3.1798871499844;
        Fri, 01 Jan 2027 22:31:39 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm68992526f8f.48.2027.01.01.22.31.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:31:38 -0800 (PST)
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
Subject: Re: [PATCH v3 3/4] KVM: arm64: pkvm: Let the host emulate the vtimer registers
Date: Sat,  2 Jan 2027 11:31:28 +0500
Message-ID: <20270102063128.319905-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-292595@kernel.org>
References: <sashiko-outbox-292595@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_223142_093729_C21FBC81 
X-CRM114-Status: GOOD (  10.17  )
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In the pKVM guest configuration HCR_EL2.TGE is 0, and then an EL0 access
that CNTKCTL_EL1.EL0VTEN denies traps to EL1, not to EL2, so the host is
never asked to emulate it. Arm ARM DDI 0487 N.a, CNTV_CTL_EL0 (D24.10.25),
MRS access, PDF page 11692: for an access from EL0 the EL0VTEN == '0'
check comes first and calls AArch64_SystemAccessTraptoEL1orEL2(0x18). That
helper takes the trap to EL1, or to EL2 only if HCR_EL2.TGE is 1
(page 16414), which is not the case for these guests. The
CNTHCTL_EL2.EL1TVT check is the following "elsif". CNTV_CVAL_EL0
(page 11696) and CNTV_TVAL_EL0 (page 11700) have the same order, and the
EL1TVT description says the trap to EL2 applies "unless they are trapped
by CNTKCTL_EL1.EL0VTEN" (D24.10.2, pages 11584 and 11592).

D1.4.5.6 (rule RZFGJP) is consistent: a configurable trap routed to EL1
(or to EL2 when HCR_EL2.TGE is 1) is priority 22 (page 7400), ahead of
a CNTHCTL_EL2 trap to EL2 at priority 26 (page 7401).

