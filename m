Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5D6606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 19:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HTOWkjUC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZwyQucxp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UnR/sA9kOpA2xTajMpnvrHoqPKyCjGZRH1sZ+jF6HV4=; b=HTOWkjUCqtuiwf
	+TXX8hxjvsPGUPwVvCsUJNApihT7AzAiUo7NGSjrPbSsrvhi+sL4SRCBZo7YSc9revIe5abukKYNZ
	mi3yjcWSsTwUMwfrjbV+aH242GfDjRGbUzLNsRIJYLF+gaAYQ0KR8wK3krXDi3Ea4sRgnVaLN4wNY
	M1kVk0LBRDsaM8tFYod54YEqwrd7TfA3Bgl2S1MSLyy0ErWEjrYWrhHKyyEL6zz3b0OwDdUZrbHSu
	5epGw+AJNCOago6x666B5RkwDPms7/7uxIM05PAYvbOOeuzdV1nHgGFP2/mBhQ+cNDKlT0HHV60cA
	XhPXhNgjbFRMHYAnD1LQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZM3-00000001Mdm-3BRU;
	Fri, 04 Dec 2026 19:54:03 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZM2-00000001MdR-1lTp
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 19:54:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9F9B7437AB;
	Fri,  4 Dec 2026 19:54:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 067F91F00936;
	Fri,  4 Dec 2026 19:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796414041;
	bh=UnR/sA9kOpA2xTajMpnvrHoqPKyCjGZRH1sZ+jF6HV4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZwyQucxp3kFFHISxYaEVbtw7d+/NqTYJFOunQbYl9BkhjKQZXZFS2W78hta7RxToN
	 5Mi6lV1bqqt/IXdLv7SMDp8maMxPLUU28PsWs1+p/MTaVRZCz19HuoL0QMWhe5Fs81
	 k7H2CjMBTgkUkRhC5QCh0/WF889CNzpCCe3Z97lHu243yPv0hxriGyD2xIiZarlDCM
	 1tEnjVkQf4WAjIR7/FVf1FDB0GsEddjH4ywLmFte+NNCIux+uI/NOXjikL3SM3gqyV
	 dFytOLZkWslPrwjzHAUl72SLPSEw6RHcr2m0D/hpgUg2hY9ekfvpZBZupZRp4DhgMy
	 lUf9RUusXhZFg==
From: Oliver Upton <oupton@kernel.org>
To: maz@kernel.org,
	fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	gra@linux.ibm.com,
	borntraeger@linux.ibm.com,
	frankja@linux.ibm.com,
	imbrenda@linux.ibm.com,
	david@kernel.org,
	hca@linux.ibm.com,
	gor@linux.ibm.com,
	agordeev@linux.ibm.com,
	svens@linux.ibm.com,
	fritz@linux.ibm.com,
	ggala@linux.ibm.com,
	hari55@linux.ibm.com,
	brueckner@linux.ibm.com,
	nrb@linux.ibm.com,
	Ulrich.Weigand@de.ibm.com,
	arnd@arndb.de,
	pbonzini@redhat.com,
	Steffen Eiden <seiden@linux.ibm.com>
Cc: Oliver Upton <oupton@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-s390@vger.kernel.org
Subject: Re: [PATCH] arm64: Remove unused gicv5 include
Date: Fri,  4 Dec 2026 11:53:59 -0800
Message-ID: <179641403539.214346.11211971083613352559.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204125945.4088167-1-seiden@linux.ibm.com>
References: <20261204125945.4088167-1-seiden@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 13:59:45 +0100, Steffen Eiden wrote:
> The removed include was not used anyways and hinders s390 to include
> this header.
> 
> 

Applied to next, thanks!

[1/1] arm64: Remove unused gicv5 include
      https://git.kernel.org/kvmarm/kvmarm/c/d741c7a99fce

--
Best,
Oliver

