Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AECC606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 02:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ffR5flGR;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=DWqm6CHw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eCGKrLfxQYn3zH+/9l1wDkAnmETVgWxJhhQKZLUdVqI=; b=ffR5flGRfgdEJUPivS9vSiwO5l
	8kQsaiKHb5ZaD5NE1w2N1vcrCrpMKcSZVDk1hdtaq2S5K4UG18bIwH0n7kVMdQZh1qTTGshcZMz5s
	ceNXodR5cUoQK/g3HaqQnkMRTmBhOvU3Ofr5Ypz6AnSpafbqSWXNFyxjuAQ7XnFbcZIh/QhF2ER6s
	8bjSa8TdFTlHbRdaXJbF0Jfu7l0QKZCNwNaZgWo0/8hlGQSeQpwSymhVyACJk4/rCZ7vJYaecmqIV
	Jtv1f+XTb5r3DVLtGaKY/apmCeB6Xm17emTdoWAOTHjyn9ZFONs52o9l1w2Ui4Rz4484ulKaThClp
	zyCbQ9fA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalE6-000000080lE-1ghw;
	Tue, 08 Dec 2026 02:46:46 +0000
Received: from esa10.hc1455-7.c3s2.iphmx.com ([139.138.36.225])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalE1-000000080kq-0kLK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 02:46:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796698010; x=1828234010;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=fXlHOy+DBuQjEjZiMk6fdzWx38zlmgpmYAJwNlzFBEk=;
  b=DWqm6CHwM1yQB9n/7SFcP49ARMugYUfo2aQ1zcoqcjAbQAyEK/xpRKbk
   WSJ5wWUNQJohV0a5BGi7SDznWnOYWlCPH5cBcQ6y/DMFwPxs3qEJxzeRo
   gbP9tLWAy7ACRq7iOj2NiadvUk/DF0RFfIme8HakQm1FGU46gVq+UScdN
   dZfSi0A9Eq6ZG5/SpZGZa+LEm9hqMyLg5gMQlbmGQng0rkAL5fB1gmT85
   yd4TYTj3enK3VxDKfy1PBoOrGxU3rA/E+SNMl+daa4nQQEZ8k9vuiWRva
   we9wFhlASgBAW9hfVUjMUvMknXILK7J+aP038U/HPsi3+rd7RIwInpLtz
   Q==;
X-CSE-ConnectionGUID: 6Efrlv+FS92r7A/T7RBlZw==
X-CSE-MsgGUID: 7r1zgYsORSOcdg3i8fVoQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="250779439"
X-IronPort-AV: E=Sophos;i="6.29,85,1794841200"; 
   d="scan'208";a="250779439"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa10.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 11:46:47 +0900
Received: from az2uksmgm1.o.css.fujitsu.com (unknown [10.151.22.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id CD9DF82071A
	for <linux-arm-kernel@lists.infradead.org>; Tue,  8 Dec 2026 02:46:38 +0000 (UTC)
Received: from az2uksmom3.o.css.fujitsu.com (unknown [10.151.22.205])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm1.o.css.fujitsu.com (Postfix) with ESMTPS id 89B488D6D91
	for <linux-arm-kernel@lists.infradead.org>; Tue,  8 Dec 2026 02:46:38 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.9.100.101])
	by az2uksmom3.o.css.fujitsu.com (Postfix) with SMTP id 530FC10003C7;
	Tue,  8 Dec 2026 02:46:28 +0000 (UTC)
Date: Tue, 8 Dec 2026 11:46:26 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v6 03/11] KVM: arm64: Dispatch stage-2 destruction by VM
 flavor
Message-ID: <axdvHI-nRQyfRiu7@FCCLS0092175.localdomain>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-4-steven.price@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204115725.45272-4-steven.price@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_184643_826332_6E6378A0 
X-CRM114-Status: UNSURE (   8.46  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/04 11:57, Steven Price wrote:
> Select the stage-2 destruction functions through the VM's stage-2
> operations. This keeps the native and pKVM paths explicit and lets a
> Realm provide its own destruction callback when Realm stage-2
> operations are registered.
> 
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Signed-off-by: Steven Price <steven.price@arm.com>
> 

It looks good to me.

Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>

> [...]

Thanks,
Kohei

