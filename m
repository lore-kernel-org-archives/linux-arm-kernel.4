Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E554606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 20:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B7VJO/c3;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=N4Zvjh9E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bNT9WRV1wnDs2ZIAxOF3xyj5EgNgl8hyRDKCUkiNZkk=; b=B7VJO/c3VGnhUd
	aPJgNdeQGDgwhHFJrpNaJuEluINM0FGuiJcCUXdAoVR56vYAuLFmaO2nMZJo6jvtp35BY315FdbiH
	bdUFe6dE6cxsYjTgjB9KiQTTld7AzUf8KC2nKnfU11sdNC9AVkyQJ6gIH5VbwNbD8SntAziNziIEu
	kfD6fXbpmsmmpsKqB1KqykOsGFmi0f+trRP86xJSrERYrpEjUyeNSqMfZckgH9VHVplZMCus7Kxpl
	Y8HBIodnheGUjXEpIaFad81QwVbjJvk3LqmNzn/WX0LMVJvAjkh20IzsoPSshp9gd36iR8fNQmfeI
	D2evDmCPUF3j4fJS2iCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidsF-00000004ZSQ-0u1O;
	Tue, 29 Dec 2026 20:32:47 +0000
Received: from sender6-op-o15.zoho.com ([165.173.180.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidsC-00000004ZRM-2AEF
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 20:32:45 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1798576356; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ZFB0PqaXWV0yRR96uK56BgQm6+QoNkcbKnW0Y8wMUcbiqaVj3AuOxftGvEA8UqPI56VVVDZyUR2OfF+MeMR4xPvkKtiXb0FvPouyDRR05a8A0z+2WuPjuZG9mb5alWsaf5482j2QGoSLdhmJDFmxBuTFDoXuhkD/myzsLzT5xec=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798576356; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=bNT9WRV1wnDs2ZIAxOF3xyj5EgNgl8hyRDKCUkiNZkk=; 
	b=RTWGAKFajKAfLuew7uBQKY1RTfQIiagJXZ//kaK5PDBHnZAo8oi2KpOh/Je5sp3CMlGD6f8Zh+m4LmhDdC4+pSxwaFV6OdxtILa6T3EnrWfgQRDXYdCVPFsguAU5lGhuZ+bRB11Pj0HG1ucLyCOTUAgki4+iPnEOzLw83l2j01w=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=N4Zvjh9EIMx92pLT+VizIzppzjNm2x3SrFGmvYMHkaAreeNHV2h8mrB751udp4u7FJOomcGxnV7fVGPdgKzIjE+V+/MXm3wDSppd1CmQ2kiydc40g/586cnBl5ur3vrbCtGgWQWubHwwqxpetZyIEP7tL2r/aY1EC4OPEi2GcgU=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=bNT9WRV1wnDs2ZIAxOF3xyj5EgNgl8hyRDKCUkiNZkk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798576355152426.20396546823406;
	Tue, 29 Dec 2026 12:32:35 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-s390@vger.kernel.org,
	Breno Leitao <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>
Subject: Re: [PATCH 00/40] Migrate remaining arch-optimized AES modes into lib/crypto/
Date: Tue, 29 Dec 2026 12:32:30 -0800
Message-ID: <20261229203230.21820-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228222145.1157409-1-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_123244_613623_042091A4 
X-CRM114-Status: UNSURE (   5.11  )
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I tested the common changes and the arm64 CE paths in a KVM guest. AES
and GHASH KUnit passed with KASAN and lockdep. dm-crypt wrote the same
ciphertext as before with XTS and ESSIV.

On dm-crypt with the workqueues off XTS was no slower. ESSIV reads with
512 byte sectors were 6% to 7% slower.

I also unlocked a LUKS root from an Ubuntu 24.04 initramfs with the
removed modules listed in it.

I checked sashiko's Kconfig point on patch 15 and it holds. I ran
olddefconfig on a minimal config with DM_CRYPT and
CRYPTO_AES_ARM64_CE_BLK and got neither CRYPTO_AES nor CRYPTO_XTS. I saw
no such problem with a config based on the arm64 defconfig.

Tested-by: Laveesh Bansal <laveeshb@laveeshbansal.com> # arm64 CE, patches 1, 4-7, 9-10, 12-18, 40

Thanks
Laveesh

