Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFE6606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=op6YUn6y;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KD78NDl4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=; b=op6YUn6yBseAMCTJGxq9vhsfzJ
	530MGoQHUIgpra1pyVxjKkAdEFtt/kAL6t5dixXehVEZK2mG+yyNuTpcBaCFwheEyA5jdMAyR+pry
	tKsmlsPs3risRP+jdnmYUyOceR17RrGPN/vsurmXkcTv4IFVQNvnZpy2IwFzXQBT6W5WYP4bkbDFC
	+NUXWhGdO+EgF6M9XgrN2d8iy9pTCkiSwjAtUxo47xdX5b67NmHUahYIs9YM+LJphAGs7hZjp1Dbt
	PZ4q5AIXzrRL4abWCyvBmXMUZynKsUfCzGcQkcp9xd3joPKXq4xEDRBOyoJjf0JlQM+kE0J3/bHnz
	MiJRFZlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwLD-00000003gGQ-3xir;
	Mon, 30 Nov 2026 08:02:27 +0000
Received: from mail-lf1-x12c.google.com ([2a00:1450:4864:20::12c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwL8-00000003gDh-3CKu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:02:25 +0000
Received: by mail-lf1-x12c.google.com with SMTP id 2adb3069b0e04-5c144eb2f43so53505e87.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:02:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796025740; cv=none;
        d=google.com; s=arc-20260327;
        b=EU6Oen4xomDsv02RFntCTGWIpChzczyCYW2+nBoaYHZNxaLwgvDVVkwxgPIwoUyfxq
         EeTUHyCGkqRkHLaXZGKsh60q7N1A3TmOlCCnFj+9UXq0OTUnwpisK/+nToVIkM0ru8yM
         Kd5nOsYIWw0pCxuePHcuDaTBioH3owOcNf0pD/kPeRN1lKOMfuCdxk6drxuAvZxJF5BO
         ajOrYDsK4NevFDxK3sAMaKWA9bLllmFMiMbKDOktHpnLa5S9aoXG/Dzci6HrbvpokZtS
         7135mVwg/Lvk6QZxB8BghJQBW6S8qzNDr4FuiP3IefUqBwXk8banoVpoFRM7p72fANdE
         JSTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=;
        fh=Txpz3PXATBIu0tQMNivMYiWJsYJQDz7UQMCz9TBg0kU=;
        b=kJgKOtNf6hT4kRJAa3OL1aDv7GA69zvKErFdgwYpGGKKyZBC6wz0TM+MJwzv2KqLpt
         bzlyEmn7/06JeGPTle+cjfyP48iOfzWF5emGThI2Nh0Q4rVhRlO3ck0ktPUzs1J2bPIZ
         xdL6gCc6SNIJo4nztMG9FWGzvwPctGIeV3QfopogCbJ4tBu/AvzTzWIHXex2Up70d0Sk
         TjG7Q/PCHw3PtX/F8s0QSTsbLm0yFqm3IL7PdXsaAe+K8rRJ+BIRUNW3xTeeA9GKcH5U
         IBTYWxtcWluvu/tkfh/aj74uGBLxmerFMgcQSC98jmsZ+9DToIzEbEAK66cRCWV+1b3O
         6X7g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796025740; x=1796630540; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=;
        b=KD78NDl47w7p6LKpRVIfNHJ946JciBUOSecEKlRLDPkByZZJGRcjLbqOP4db7LHyQJ
         kEuJOCZhrZB58zwuLP2Ofrv7XmwN/YDL5/uExxrLBWNBI6qQ83i/MnF9V1bDZ1WwQQwK
         N0io9lkxs9TeJC3AjMeA3mTy+qZXI11mFP9iy9Fg7s90veVFFy5fQ+to5WKKsdLeXaJz
         zNlkrxX8Jin/iWEsqLvAyg7oSGlh9AYKhWwmK++HcI/Ko1Mv9PjZ0cOynWQRv3byTqwr
         /wc6N/WjhDxEtEe6azggrWBMvKNsKrE3wid6evOIWM5UA8lFjP0TU18Ut+dlwY76nBKM
         koqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025740; x=1796630540;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=;
        b=Uxd/alPLkgEhMEtNvvCXonkR4VXfGE+7STZXkg/wH7yATVCxWHcCKb1M/Z0sNwiQO7
         xeWElfa7eVpx1+Wv5kmIuz9VRr49WemmM3uNZfI7N5Ynk9pCa2bbxNjCxeLqiV0PyD+z
         pVjUHi7vF8LrALMQ+F8PAZ6ijUFj8KdHJ/4VAgB4NiNsGYhezDJ2EGY3uawUTYWMFK/C
         9378KR7qKAmDIvu36zXwJ7lkuoBPW8mBecPGY36clnCXgmx4Q+CfqfkM21azNw6lStgH
         129+gDQdEotKB+/+2GWCFVFOLIRCavyttgTHgDni4hsEBX23uW1+YzKPgaOjjum9bY6m
         1SZw==
X-Forwarded-Encrypted: i=1; AL+hErGw69UA8/Vb4wZs1d0BuqsZYKOOx+M9ZxMxvq3bSgDGfpF+K+I0ZtIaAJ0HvXptxKahFWG/JRsyXeU4kDGZtVeD@lists.infradead.org
X-Gm-Message-State: APuU4Z9SnhB5wgF5/K9Ne2pPZj720Ge1Js0ThyprfjYPRsLhc4QmByg0
	oXH9x/AtFIr6LJcv5FsSwvf4bcDlkzi+4fqnjC8igWlpMWMtFnjcQYFdpMWG2GvH+jPULOAFaNK
	/46fJNqTv+cxCvJX2u0RZXIL/z1EWn4zEF3m8vOZK
X-Gm-Gg: AZFdTZckfA5wVBeimoZl7vPlUjNOLPt0yx9Hc7aW/IF9/TXehcRyJf6DtQg72lBhXDi
	LwRs0bv3mou1JVxH+gKk3nmNckPQ6Lo9g+xU1o2H7gYBkIwh4nl9DhI1nBWCnJT3tPrag6RQSVz
	Bd3OAMl5cP0+Pb+lcN7mfjf30UGa/Xlv/QHGX6h+u0l8Q4avf4fgEP7LIuHpfWBOzdJ8JsnG0LC
	T+exf+FrfwsUdXT9S8RXI/ehUMSqVKj26UYHeLNxKDlZ9pFbT7oQ5w0mNU0bRzcGRavuCK6+Ihx
	KBYbSXlXKW5UqABd5N44aLWFzxYiamDVNz4V8WQvo5py8rc19XGvg0R5lOmG3PHisdKdU/NXGHK
	mnWoDkzatTfwJnQ4RChzQkQzOcW+RrpzDJik/GhGoIsS0SkM/SW0WRjI6zIgfnPP2pdxN2+FgMa
	y0HMrh+Ap60DX2u+v9TBu7lBel8i+RaEA1XnOtT5fWQcUL1CE=
X-Received: by 2002:a05:6512:1250:b0:5c1:4cd1:131e with SMTP id
 2adb3069b0e04-5c21a261fbamr990505e87.11.1796025738504; Mon, 30 Nov 2026
 00:02:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123104233.95710-1-steven.price@arm.com> <20261123104233.95710-3-steven.price@arm.com>
In-Reply-To: <20261123104233.95710-3-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Mon, 30 Nov 2026 08:01:42 +0000
X-Gm-Features: Aa3M54p6RROCOeZwhFYjmbz84v47I-Ua8_3-ZFyMvRi_divT3TUxV6AhRjLMNsE
Message-ID: <CA+EHjTyUYSbzXu2bZKyWxgkrLwh+Pq+wL0MVgQvoSPcHSTRLFQ@mail.gmail.com>
Subject: Re: [PATCH v4 02/11] KVM: arm64: CCA: Introduce Realms
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_000222_843619_2482BB53 
X-CRM114-Status: UNSURE (   8.55  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Suzuki,

On Mon, 23 Nov 2026 10:42:22 +0000, Steven Price <steven.price@arm.com> wrote:
[...]
> Introduce the Realm VM flavor and per-VM state tracking. Realm and
> protected pKVM states are mutually exclusive, so share their storage
> in kvm_arch. Adjust the protected VM helpers for the new flavor.

nit: this patch no longer changes the helpers, only their pKVM callers
in arm.c, etc...

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

