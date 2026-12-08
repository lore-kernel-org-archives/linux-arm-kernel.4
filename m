Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA93606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 22:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yQUXSpJN;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M5a5sdbM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fdHvHZqH1NBgST9NeAhPIM+iaVHx2EA/fOZXcqxg3Rs=; b=yQUXSpJNT5DDU5elkUix5xsqBq
	s50g+60a9ayJBnaAQVCWecBiha/R7LLNvcGW/EbkwwF19HomvRGxjycMA2E8nR8crBUCc7F7mBAiE
	8x0nYljSbOKlMzEPCK+SKJ8GWm5mu0NjCJQACsZVb2fd0i6aL8Ri61Zz23JTSrlC2KN8gf97STgFM
	KVJmYuQeR95W1MghDMpclDIv1baIapL6KIb9ZUaa+1mK0+eojxTUpjYTZd1Me6fXaRP5lFBNCAwPR
	3Q++sdnsEn4ANhre1pJu8yErEUklDrTGDhPlGSos9tBiKKT+TEtZveO8e93tn1ZcAOAQmSqyuAKgh
	VzjwHvaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb46E-0000000AWiK-0O5o;
	Tue, 08 Dec 2026 22:55:54 +0000
Received: from mail-oi1-x247.google.com ([2607:f8b0:4864:20::247])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb46A-0000000AWhb-3f0k
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 22:55:52 +0000
Received: by mail-oi1-x247.google.com with SMTP id 5614622812f47-57eec0f63e8so276103b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 14:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796770548; x=1797375348; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fdHvHZqH1NBgST9NeAhPIM+iaVHx2EA/fOZXcqxg3Rs=;
        b=M5a5sdbMQseB6kt4xw+2n+UjWMYZi2WHSoIXNXySKltdnXLCSpL7lN/CXWaOnUAjUe
         lvnVDvYRPi4qE0m3Q42uDAVVkqJRoZ/UBQCQ0VInGzTmmkAcIUCjy+q7W+xLHaAS7dG4
         3vLwh4k3lcpCI93qiMLxC6SQIkaXO+UgmL7xeQnIQbyBKzaT4pOBHxEqFoOs0ml/tYhW
         IiGX+zDnFozdrz3bHSApb0MY6BZ2EXrME7+fffIVFLL82haFpamInx31GFsOH0eNxoPt
         +pVdpHVBLh4d3rnl19A7NUKiZwQzqcRL4o++32OhKpdtStR7rZmX1Lqj6SYsU58/IcBH
         VDog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796770548; x=1797375348;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fdHvHZqH1NBgST9NeAhPIM+iaVHx2EA/fOZXcqxg3Rs=;
        b=wSHRA/Z5nUIscWPEHQQ/rFKYyc0QBgjYXcx6c1n85HTSPd4jYKyvB4uEUHDP971WoN
         AHPLSTYoavYjY1C4zC9beSRxw4XDxVHz97lb91k5s5fLb2DbspJqFpa+JXiNio0Xfzv9
         Z2AOaLj405pc56gsaPf8Wrh6HPADN8L3OOrra3Q23w+J2cVbzL6IIeEZ8XxX2g/lsSVm
         KZyxz0LbZ/ZfgBGgmDxAD//RPXHJE+s07BvCpV0husRKJiC3lUrm1gUIkXMLe716tmrZ
         knf3FCZ6mEPReQYluiKATarYQzHD2hkR188Jepj9zdKIS2r0kbkGgbdhjDKoKoLzI7vl
         drnw==
X-Forwarded-Encrypted: i=1; AL+hErH4su8TZn3iWrY07sdtEPWMTKlPI9bVsG1JPg1ekTtiOKkqc6H1SL7SAB3zgDx87JfDswGaBghmGhZirfSGy4pN@lists.infradead.org
X-Gm-Message-State: APuU4Z9zTH0Cuc6dxvAoHJR1O42vqo+9grKu1DQMhyDZrLcciYTM4eYe
	NnHPFDZOeLVObV+3o6rC8gRCLYxEAyvQp2vPMMnKPF55Fs/RTbDO4iivp/7Cd/7kcdmccWqx5ub
	BCsa9rTeS6y8Kev8Rq4YAsiUJEw==
X-Received: from iloo12-n2.prod.google.com ([2002:a05:6e02:610c:20b0:54e:9044:5802])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:14d2:b0:4f5:6c14:7978 with SMTP id 5614622812f47-57f93d9dce7mr705209b6e.24.1796770548100;
 Tue, 08 Dec 2026 14:55:48 -0800 (PST)
Date: Tue,  8 Dec 2026 22:55:47 +0000
In-Reply-To: <mfvprh56loblfqsot66kotvzndefpgrmk2cothbqzy7h464u4o@ogfvewmkuh4j>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001335.2306714-1-coltonlewis@google.com>
 <20261202001335.2306714-3-coltonlewis@google.com> <mfvprh56loblfqsot66kotvzndefpgrmk2cothbqzy7h464u4o@ogfvewmkuh4j>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208225547.981407-1-coltonlewis@google.com>
Subject: Re: [PATCH v3 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2
 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Wei-Lin Chang <weilin.chang@arm.com>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_145550_947087_F715B2CF 
X-CRM114-Status: GOOD (  11.16  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 11:12:04AM +0000, Wei-Lin Chang wrote:
> A local AI review spotted we can query just the starting point to avoid
> ranges that have a different start. So:
>
> > +	for (node = interval_tree_iter_first(&mmu->guest_s2_mappings,
> > +					     mapping->nested.start,
> > +					     mapping->nested.last);
>
> 					     mapping->nested.start here
>
> > +	     node;
> > +	     node = interval_tree_iter_next(node, mapping->nested.start,
> > +					    mapping->nested.last)) {
>
> 					    mapping->nested.start here
>
> I think it is correct.

Yes, mapping->nested.start <= mapping->nested.last even with the MMU
index tag bits, so querying just the start still hits every exact
duplicate while skipping entries that start later. I will update both
iterator calls in v4.

