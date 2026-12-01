Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D94606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 00:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qdwHHObE;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N2Ojcn6B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y1l+NmmhA95HJM7wTiyC4E1skCgkqpTRzPQduzA0goc=; b=qdwHHObEOU6/QroVX2vc0E20cO
	liiRq7NSPfH7ddF9Y3cXoSymMBTHFeFVZm812Q+30QSqCJS4OFM0eUTOXjaFyVk00WfV+jrXign7d
	Rm63L9vK1XnJRCUtPDheU4Z3GQvVX1Kbs66Gbri6ZugeSdvSqRs6FS23lcccwAD/CGLELUiYVd7Rr
	I3i/zczlN7oFlZyr++VM9j0cJjRhtZXdAB4BiSbiciqcKuoJgE9c5LIodwDjAuLT5LsKXHiekLoC9
	WQq8HmMkFpx/JGQGPlFNvO1VTxIWi6pmjWqj54rMK33fM7C43DyupJloc3DxumR9a2mA0xxZr6msH
	5tseypJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYBYK-000000066oH-1opb;
	Tue, 01 Dec 2026 00:17:00 +0000
Received: from mail-oi1-x247.google.com ([2607:f8b0:4864:20::247])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYBYE-000000066np-3Qg1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 00:16:56 +0000
Received: by mail-oi1-x247.google.com with SMTP id 5614622812f47-4b597558c4cso11688804b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 16:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796084213; x=1796689013; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1l+NmmhA95HJM7wTiyC4E1skCgkqpTRzPQduzA0goc=;
        b=N2Ojcn6BJzbNbrcKsDA5gOwL3QtycJ0/8nX4NPfQVRo7HAo7Xiw0/ejoUyH/Fs5zNg
         /NqHnP4sNRkr+tjcCAIVvcp0vKLRNmZhmd89nd152xZGSp9jdWcy8ORg8yU1ean+4DXy
         7GPzGVjYDGKm3Z6UxLYT8rqkV2NScJtHsn3QLMEscS8dqQK6URBNlfDR5AueCI/WA6+6
         T0YCLAuNroSHNkrb8P+uXH6OcMTC8v/pzSX2EpJODoCWDVfDUwoojAFsD78V55tny2Cv
         ROCVkP6oe64ufY3VZgjIGLVB/UIpzRP/oL82kAGfbzNoVX0w/93QhCrVChFLJOB6OM4r
         fLlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796084213; x=1796689013;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1l+NmmhA95HJM7wTiyC4E1skCgkqpTRzPQduzA0goc=;
        b=H4nZyUgFI2oi9SILAfxDX2LcEQwxTBThfKfDgnjQLSyZhhHHP6oE9O92qcby1qhDwl
         R2pT6erYxnU40fXkG103r2DJOxeg9d+4D2vHTRfEhzFbrdY8XJkjbksody2va0tKZ7Av
         iPIjPLZr9b1060TM00XXr3/8YkpBmp/7N8yTyI6mTRJlMXDlKAogED59c0wZqoSXac+F
         Aih0N/sgAX1XZoxRF2dZ7qd57DWqLQkVTKBxOReoodwN+54qtWDg5MB5NYdBkIsm9uSU
         4S7NtEujs8sCUvYaGMpD44y7bY88Yt+d1Kq1CViw3CKMarAWKDSztsxj1aePbWTJzThp
         LZHg==
X-Forwarded-Encrypted: i=1; AL+hErE6yQtL0+JHu0JCEteRpuB0uGWFniRdqg71khMFenedwBIPA0efXrrNvd5qD/tgyiJKgYWFK5J3dJ/6rh1F8fpX@lists.infradead.org
X-Gm-Message-State: APuU4Z8Vut2zXsc82zOIjHFNP5qPHXatxNozNNlgXnN4cxiqd6tddiC5
	socDEZ2DeyU0tNTPUQkHRV2xZ9+FXUm9uus7BHmZdAmDbT/EClJ3SQQ2rqbwjOIJSFZLanXrFbQ
	uSvtU8ot9zSN5CD4Vk3EdFtWZcw==
X-Received: from iocow4-n2.prod.google.com ([2002:a05:6602:c5c4:20b0:9c4:bd6e:a838])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:151f:b0:576:b73b:f273 with SMTP id 5614622812f47-57a0a404fcfmr36448512b6e.21.1796084212742;
 Mon, 30 Nov 2026 16:16:52 -0800 (PST)
Date: Tue,  1 Dec 2026 00:16:01 +0000
In-Reply-To: <6a874faa-04d0-4c8f-aa23-2a80fa1fa379@linaro.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com> <6a874faa-04d0-4c8f-aa23-2a80fa1fa379@linaro.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201001651.930488-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 00/33] ARM64 PMU Partitioning
From: Colton Lewis <coltonlewis@google.com>
To: James Clark <james.clark@linaro.org>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Russell King <linux@armlinux.org.uk>, 
	Jonathan Corbet <corbet@lwn.net>, Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_161654_860753_F6F192F1 
X-CRM114-Status: GOOD (  11.64  )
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
X-Spam-Status: No, score=-21.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

James Clark <james.clark@linaro.org> writes:

> Tested-by: James Clark <james.clark@linaro.org>
>
> Re-tested some of the old bugs and ran the Perf tests on a partitioned
> guest on Orion O6 and N1SDP boards. Also tested some basic Perf commands
> in a nested guest using your QEMU patches on the FVP.
>
> Had a quick scan through the patches and LGTM. I'm impressed you managed
> to get the sashiko comments down to just one for such a big patchset.

Thanks for the testing and the compliment James!

