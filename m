Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BAAD606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 15:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K3bb7vad;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tBiGHS4u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XF1iOA3x65FutaAfrqc0wTR7nJMalP9+I/B44QLXHmc=; b=K3bb7vadW/mCLxvEv4LSxhnldp
	8OXnwpiyk1VHpVi1cjw6BWJkfzZCrGTtVY7HIAWCSXfYmuyZntKtTx0D0tfPqrJykYkrWW85CWaEU
	+r9bfdsKdgPR1xwd0Fllo7IcjOo9y2YU0mAriz35esg7RFbvKjowA777Gl8Jeau1CcEnXCv6jCkAC
	yag8Mdj9ilv34Mi4x9if/nrRW8XE3ocS+Tz93eW2JY/OgOd3S5IR1x7edexZS9t/4R4VGLID/yVsd
	7yLyWxC7FbB3uFpbhB5NnFarBDsUz5wNkqkVfYMws4yxYdKpVU8Q3U79QkXFT0gU82z0n6BXz3Fc1
	fDTMPn8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDKh-0000000HCSW-0VLy;
	Thu, 17 Dec 2026 15:23:51 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDKe-0000000HCRX-0llw
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 15:23:49 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 965A71A1AFD
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 15:23:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 64459604ED;
	Thu, 17 Dec 2026 15:23:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A25B7103C110D;
	Thu, 17 Dec 2026 16:23:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797521024; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=XF1iOA3x65FutaAfrqc0wTR7nJMalP9+I/B44QLXHmc=;
	b=tBiGHS4uT2v832+OdR96U3ncmkveTdnkfysed4mrE+PDgUpti7Mn6yzhmxfY1o23+xK/5J
	+BWq38zjHwDNwHQEzk3XVoKFKkStM+uLTRQmhDM6SFkKYxPl37vr/4sYFjdGvfshiVlhB7
	Cfrr32tTjNs/ehRNf7YeA8VEmWFaG9KzqY9E/ifhXlevpzW0wd15wHak28a0mZ2dAiaVWW
	UDlh67CknuZYXVeQqwXBi4zINNwvcPjc1DXk8k8bTXEgtLda7TyzlvKDW9cao8tPk3UCTe
	PwkZH1BDrJFMw9t6nIhouZBYyC1VRLc6g5zKP8Rq+oLDJwCIWv7rs1AxKtPFhA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Mark Brown <broonie@kernel.org>
Cc: Jacky Huang <ychuang3@nuvoton.com>,  Shan-Chun Hung
 <schung@nuvoton.com>,  Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
  Steam Lin <stlin2@winbond.com>,  linux-spi@vger.kernel.org,
  linux-arm-kernel@lists.infradead.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] spi: ma35d1-qspi: Fix continuous reads
In-Reply-To: <4b958fa7-deb0-4056-9be8-4ae2b1b44f19@sirena.org.uk> (Mark
	Brown's message of "Thu, 17 Dec 2026 12:50:15 +0000")
References: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com>
	<4b958fa7-deb0-4056-9be8-4ae2b1b44f19@sirena.org.uk>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 16:23:41 +0100
Message-ID: <87y09oc4n6.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_072348_358916_D3C0FBA9 
X-CRM114-Status: UNSURE (   7.70  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2026 at 12:50:15 GMT, Mark Brown <broonie@kernel.org> wrote:

> On Thu, Dec 17, 2026 at 12:44:29PM +0100, Miquel Raynal wrote:
>> The controller is arbitrarily limiting the size of the SPI
>> accesses. Patch 1 drops that limitation, which makes it suitable for
>> flash continuous reads.
>
> This doesn't apply against current code, please check and resend.

That's moving fast :-)

Ack.

