Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADD1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ms/XlOVQ;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NPJq6PSq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+GNrZmYEMO9Qn7Qfoq57UrQonitLkBxqCEg5QJWotGM=; b=ms/XlOVQG+fDjQ8SdqzXXBwYNE
	eK+SzPN83BvteZXxdrPsUf7D/BhW/DUQtzBaOcuLxNnjMuaYebv75Ch4J4HB3mu5pWutf158moGGA
	iKE5Of6hnbe37UTDyk1UWlK6su0xe1SaGyFvqmmFtOuhQIGlfyfb9hl2F0+0G00SylZSWFnrCw9X+
	kYG1Ao2gb8WVIohpWnmTc7eGRIvtYVgUKDEbyeOimw80uBi+YyfO/k8zsJmgBh54c0reDb4rP/x5O
	8iiOwSUv6mnWWwfNIpUPFRWwbXzuQhml1Tp5JqLo8bvh5eR/T5YYrDo2J7+QMqBhVT4TS4AcPkrV4
	edMXtfCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdb5T-0000000Bip8-34G2;
	Tue, 15 Dec 2026 22:33:35 +0000
Received: from mail-oo1-xc47.google.com ([2607:f8b0:4864:20::c47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdb5P-0000000Bion-2pCT
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:33:34 +0000
Received: by mail-oo1-xc47.google.com with SMTP id 006d021491bc7-71acf48ae14so1674886eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374010; x=1797978810; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+GNrZmYEMO9Qn7Qfoq57UrQonitLkBxqCEg5QJWotGM=;
        b=NPJq6PSqPrAs2LDNMP1me6kMw58uF3W905ZS9sPkz0VIl7Q2i/f97FQMZFpkpYS8ZP
         KR3MCWVFpO7WHeII4alUzSu4om8G5QELd66M36IixBMXiX8PkI5NN9Tj+0mg9l9jbcuj
         e7wzNz6lWY1lyAe+JqqRFfPPp5oKVQV9XUhzTCT8TMTy6DMJCFRjNJ0eSqZH3FRecI8B
         WAqhOUHlrkd8gX50NbZt6vbaEJDfqYrn4PlPrW5TcpLGbow6hMiy7o23HJKhl+OhKFhK
         kIlGfkwQsLUOVdeR9SYI6kH3cgez/s3RI7q3l/XKQFsb8myggrD71Q09umP8qZ3IyiSd
         m+Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374010; x=1797978810;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+GNrZmYEMO9Qn7Qfoq57UrQonitLkBxqCEg5QJWotGM=;
        b=tuxq/7VvbdjW4NQi2EcDLodkOWVoBqYBqnvt9K4VUBUexTDKdNeFUeCaWRvymrUdI5
         jY8Zm/qbWPiyz30DiiowcuXJ5DLtJas4VmWg5D5W4SHw9ydZfrBesVOODhz0XdcEX80O
         BmCgCCt9UIzeA0G8cJySNtdgu0RuFUT6EpEkdQFR9iM48JBPVVWU8aDymIVmFLc74R/k
         KgS9jhvhPqHfjf4cr2eACuAjQ0T/WNOZpDG77GJPG8psjek/s/azqLuMGVTPJmAAGFjH
         kD0qxrF5ArEtqCBNDP6p1dUmvI1DcydymHVOxlzPgXUaku8XwGRNCBCfraL9kBYK6n0k
         li9Q==
X-Forwarded-Encrypted: i=1; AL+hErE8s3RbHP87koSMNdTlb1w1xHQ4gNSV/xD0OHKIqKoFXl9ftNffdE+a55M6hVfdHu7ZTI/Rx6GuS/xOSy111z1X@lists.infradead.org
X-Gm-Message-State: AB4q+uF5EMlVGatxqfZP+bvmXb90w2PDIZhWiNsnYxH+rbJIBG2owFr4
	Q0ieqA6aGrv5xZxPcfi9yB8sqOhROU+c2efeduggOs6I97AQqMIocQ6fTtxdFcCjRGeL+mBI3xg
	5wg4p9I2v+8OFFNgt2zRBrng41w==
X-Received: from iloo16-n2.prod.google.com ([2002:a05:6e02:6110:20b0:550:139c:f3a2])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:55d8:10b0:709:f34e:e466 with SMTP id 006d021491bc7-71f6e9ce4admr449846eaf.88.1797374009723;
 Tue, 15 Dec 2026 14:33:29 -0800 (PST)
Date: Tue, 15 Dec 2026 22:33:29 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215223329.2819879-1-coltonlewis@google.com>
Subject: Re: [PATCH v11 00/31] ARM64 PMU Partitioning
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Russell King <linux@armlinux.org.uk>, 
	Jonathan Corbet <corbet@lwn.net>, Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_143331_745857_DF5DD583 
X-CRM114-Status: UNSURE (   8.04  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I see Sashiko got a pickiness upgrade. I went through its v11 findings
and found several real fixes for v12, including FEAT_PMUv3_ICNTR
isolation, downgraded guest PMUVer trapping, ACPI hotplug cpumask
handling, perf ctx_time_freeze, dynamic HDFGWTR trapping for untrapped
PMINTEN/PMCR_EL0 with pending overflows, and hot-path overhead
reductions. The FGT indirect-access and HPMD warnings are false
positives, and the emulated PMU HCCD reload item is pre-existing.

I will queue these fixes for v12.

-- Colton

