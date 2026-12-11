Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33402606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uumma5Qh;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NXw0KYgo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P79hUDevOpi96/jEfoCHL2LbugOb0rHgdyYtZZf2C3A=; b=uumma5QhUa670W86yAIObLCgX/
	xcVVDTqkXsV1+5FC4+OJwB/jmMhx8TEZjyt2232EdUHMRBY1mTQADvDMg2W8WSz8ayAc+HhbKnPg6
	/3JlyLnkncKW3sOgu1lcI+EjsAnHRg5CWTIfzry4WFEXgsT8D4jDl+MGTkNkxU+Vo/DbFQSlH0ljb
	FBxvZwovR4NtxaHy8Imn/rJxife9tOAHW8UP+r1mc+8EOcUeAb+1L5ZJTw/yUNnG5+8p+ph/dvopa
	3p3IjIQJizNn8hMitq1Y9X5o6uFHNDvjqWoqaw8bjM+faxD/TI5F5CbrwzjkSJzi6QohtlvMkTaJB
	lFffVxAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5IN-00000001fGh-2WtO;
	Fri, 11 Dec 2026 18:24:39 +0000
Received: from mail-oi1-x246.google.com ([2607:f8b0:4864:20::246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5H5-00000001dfC-3bm8
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:23:30 +0000
Received: by mail-oi1-x246.google.com with SMTP id 5614622812f47-4cbf700ddccso1090300b6e.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013398; x=1797618198; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P79hUDevOpi96/jEfoCHL2LbugOb0rHgdyYtZZf2C3A=;
        b=NXw0KYgoggnVfYCboexcOk51k3DS/ojhhQQ6RJqJFw1UfyHCkWKwd/vj7PRrwjaKZu
         GRZSaOwUkxUh9TwOENFk/5xJVmZpWL7cRCkxiO/WFstfxOLEiegco/LjrIS4++SyMeMt
         5QfGd+kLQEQsiQlChFt1GeeIRp/p0+CmZSOEiOemIY9usCcQJ2uuHFxI2+fz6+5iGV3Y
         5yfkceRUvXqH7Gj6Ud7Bu63GDktLq6exHi279vRflqyBCVI4aogPPinpKO8aPtLdaDLh
         zykDfoEifOt1jN0lQgn2UNjW4Fg0+drdtRsJjGF/ZFRXx7POtDqXtl8OgqR0Vxg7TeTq
         fx0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013398; x=1797618198;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P79hUDevOpi96/jEfoCHL2LbugOb0rHgdyYtZZf2C3A=;
        b=F6tec5wPDRh4mGagBsv/aZ7JMi/BSwesJtTq2MzimIN8OXIGGmH2ms8A2Tvyg2Lzlg
         WpIZkPf4sNfiSDwCluQaieejKfG5c5N5M5TlRuZnjKbS/pNw14Il6CTyu2zZs/PKd5qe
         1VXN4zQq/p7Qg8XWNeueUSOOK04GHOqEvMJRW3DS4MaJzTO5WEjLl13T1254uT8ilVOj
         uBG3kAP3KCOzh0EuVzx5jnUuICQ8HZGiXA0c7uzd/KeVmvhC0TebJruCd+BTKCWPR+C6
         djvBnfu+zGPp2ZR+D9tqdXTUzUUMxDLXo0/f4GHKSav9yy0IBNMt93fQDd8R54vyThzg
         mVoQ==
X-Forwarded-Encrypted: i=1; AL+hErHidb3L1GnHOOpgo7EQ2WTHIsQ9pDNhDnaVE20UN/7IIW462EqMz2TknH5twzR4csxQmPlQnbwSGYXUV/36xVlZ@lists.infradead.org
X-Gm-Message-State: APuU4Z8QT6n68BcWJ7sUt/TIg76BNwebVXPlJBqFyY9S1WEZ65K3mnLJ
	maGNlzBoNz5Wt5NTIH1xTPve6Tx1hpZ4eF8/14G92FSZTRuO4/KknPDSZaok+rLP0fQhBC89k+q
	tmGo5E+sgulu8Xoh3JNdhPJIXRg==
X-Received: from ilbek18-n1.prod.google.com ([2002:a05:6e02:4f12:10b0:54e:8b50:f9d4])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1a29:b0:57f:8573:1db4 with SMTP id 5614622812f47-57fc6272cbemr3720879b6e.21.1797013398052;
 Fri, 11 Dec 2026 10:23:18 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:34 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-28-coltonlewis@google.com>
Subject: [PATCH v11 27/31] KVM: arm64: Forward FGT traps for PMXEVTYPER_EL0
 and PMXEVCNTR_EL0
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
X-CRM114-CacheID: sfid-20261211_102320_413261_F7D464F2 
X-CRM114-Status: GOOD (  12.03  )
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

When an L1 hypervisor runs a nested L2 guest with a Partitioned PMU
(vMDCR_EL2.TPM == 0), L1 relies on fine-grained traps in HDFGRTR_EL2 and
HDFGWTR_EL2 (PMEVTYPERn_EL0, PMCCFILTR_EL0, and PMEVCNTRn_EL0) rather
than coarse-grained MDCR_EL2.TPM traps.

Add SYS_PMXEVTYPER_EL0 and SYS_PMXEVCNTR_EL0 to encoding_to_fgt[] in
arch/arm64/kvm/emulate-nested.c so L0 forwards fine-grained traps on
selector-indexed PMU accesses to L1, using PMSELR_SEL to check
HDFG{R,W}TR_EL2.PMCCFILTR_EL0 when PMSELR_EL0.SEL == 31 and
HDFG{R,W}TR_EL2.PMEVTYPERn_EL0 otherwise.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/emulate-nested.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/kvm/emulate-nested.c b/arch/arm64/kvm/emulate-nested.c
index 5fa2570db639b..bd353aa2d0f18 100644
--- a/arch/arm64/kvm/emulate-nested.c
+++ b/arch/arm64/kvm/emulate-nested.c
@@ -1324,6 +1324,7 @@ static DEFINE_XARRAY(sr_forward_xa);
 enum fg_filter_id {
 	__NO_FGF__,
 	HCRX_FGTnXS,
+	PMSELR_SEL,
 
 	/* Must be last */
 	__NR_FG_FILTER_IDS__
@@ -1875,6 +1876,8 @@ static const struct encoding_to_trap_config encoding_to_fgt[] __initconst = {
 	SR_FGT(SYS_PMCNTENSET_EL0, 	HDFGRTR, PMCNTEN, 1),
 	SR_FGT(SYS_PMCCNTR_EL0, 	HDFGRTR, PMCCNTR_EL0, 1),
 	SR_FGT(SYS_PMCCFILTR_EL0, 	HDFGRTR, PMCCFILTR_EL0, 1),
+	SR_FGF(SYS_PMXEVTYPER_EL0,	HDFGRTR, PMEVTYPERn_EL0, 1, PMSELR_SEL),
+	SR_FGT(SYS_PMXEVCNTR_EL0,	HDFGRTR, PMEVCNTRn_EL0, 1),
 	SR_FGT_RANGE(SYS_PMEVTYPERn_EL0(0),
 		     SYS_PMEVTYPERn_EL0(30),
 		     HDFGRTR, PMEVTYPERn_EL0, 1),
@@ -2617,6 +2620,16 @@ bool triage_sysreg_trap(struct kvm_vcpu *vcpu, int *sr_index)
 
 	case HDFGRTR_GROUP:
 		fgtreg = is_read ? HDFGRTR_EL2 : HDFGWTR_EL2;
+		switch (tc.fgf) {
+		case __NO_FGF__:
+			break;
+
+		case PMSELR_SEL:
+			if (SYS_FIELD_GET(PMSELR_EL0, SEL,
+					  kvm_pmu_get_pmselr(vcpu)) == 31)
+				tc.bit = HDFGRTR_EL2_PMCCFILTR_EL0_SHIFT;
+			break;
+		}
 		break;
 
 	case HAFGRTR_GROUP:
-- 
2.56.1.987.g2ec0ab4260-goog


