Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3D3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 09:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hIhUxjSn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=folker-schwesinger.de header.i=@folker-schwesinger.de header.a=rsa-sha256 header.s=default2212 header.b=ppIS69VB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:
	Subject:To:From:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NO2g/0fp/vVCTS0287kMZ4O1kIypQQ91XONt7ukJSEo=; b=hIhUxjSn3reVm2
	SNXWitPNcZStZM8ztTGrbTbh4epcvq2R/+vrV+i8KZz+/Km+/kWVTGHX8G2XHkj54bJJjmdyGSjAd
	tAzTFOZohqcB9gNcFaweEBPJlmi24rzUFSeHXdGhCtrtUCGzpHE5lOnjs/+FTSNDs7dJFnpyz0E6k
	s0rwLWUeDSAzsWadL+RojYOL6qoboT5WYco9PXjFajmjqnfIyxYjZ87D+nO5yAd2Zy9AkQJIRlU0U
	XVOyMvrIFX2mb9gpCZJpndNjktrBBJZtiSjc/fHUe+Jp+mwX9B7IOKpTsnxuIbEVyMgecjUB4dErl
	xmhnhPpcj3nMADGS9gug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarGp-00000008aY1-0Ri8;
	Tue, 08 Dec 2026 09:13:59 +0000
Received: from www522.your-server.de ([195.201.215.122])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarGk-00000008aWH-205i
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 09:13:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=folker-schwesinger.de; s=default2212; h=In-Reply-To:References:Cc:Subject:
	To:From:Message-Id:Date:Content-Type:Content-Transfer-Encoding:Mime-Version:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=NO2g/0fp/vVCTS0287kMZ4O1kIypQQ91XONt7ukJSEo=; b=ppIS69VBAlSOcEqsfYbWVF6cDk
	yxTXD/N0gJOgdjwVcXKpQ8mQu2QUZFs60t2YbHCDkHG15uKitjoWWJpshKEc5/gQihB9o3x8s2PVM
	GM291+vEy7loMAfIpaulZaPqv1WSYlPhIzpOOJJwTne03xMiwsFtm6+fHUUa2h6G6B4gClSFM2thr
	aPnnieJoU7gJbJGbXulEFBzXPcaucgiJD7EyVcRr6n2EQ8uA65RtBtixhlxVfWudcsvLBZQ1wPqyV
	/frOe0v+iv5FOJaM7EpFmwX/4I3Fu8e/D4a7iJ1Wt0GFqIl4fRqZ80XSS15HyIFmOaxenMEL09j8E
	xc/jaWsg==;
Received: from sslproxy08.your-server.de ([78.47.166.52])
	by www522.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <dev@folker-schwesinger.de>)
	id 1xarGi-000Pa4-2f;
	Tue, 08 Dec 2026 10:13:52 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy08.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <dev@folker-schwesinger.de>)
	id 1xarGi-0006mE-0g;
	Tue, 08 Dec 2026 10:13:52 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 09:13:51 +0000
Message-Id: <DNF8IR4U297S.BNIULN1D32L8@folker-schwesinger.de>
From: "Folker Schwesinger" <dev@folker-schwesinger.de>
To: <kernel@nullptr.com>, "Vinod Koul" <vkoul@kernel.org>,
 <dmaengine@vger.kernel.org>
Subject: Re: [PATCH v2 3/3] dmaengine: xilinx_dma: Allocate AXI DMA segments
 in ring order
Cc: "Frank Li" <Frank.Li@kernel.org>, "Michal Simek" <michal.simek@amd.com>,
 "Suraj Gupta" <suraj.gupta2@amd.com>, "Radhey Shyam Pandey"
 <radhey.shyam.pandey@amd.com>, "Alex Bereza" <alex@bereza.email>, "Tomi
 Valkeinen" <tomi.valkeinen@ideasonboard.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0-47-g11dda97675fe
References: <20261115-xilinx-dma-work-v2-0-681ed00c15a1@nullptr.com>
 <20261115-xilinx-dma-work-v2-3-681ed00c15a1@nullptr.com>
In-Reply-To: <20261115-xilinx-dma-work-v2-3-681ed00c15a1@nullptr.com>
X-Virus-Scanned: Clear (ClamAV 1.4.7/28205/Tue Dec  8 07:27:31 2026)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_011354_516283_E08E3879 
X-CRM114-Status: UNSURE (   3.54  )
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 16, 2026 at 4:43 AM CET, Jeff C. Jensen via B4 Relay wrote:
>  [...]

Tested on a Zynq-7010 (with 32-bit S2MM) and a Zynq-7020 (with 128-bit
S2MM) with an IIO DMABUF client on the dma_vec path. For some more
details see my reply to the cover letter.

Tested-by: Folker Schwesinger <dev@folker-schwesinger.de>

