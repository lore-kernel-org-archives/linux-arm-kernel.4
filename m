Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1027F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 09:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aasln14w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=folker-schwesinger.de header.i=@folker-schwesinger.de header.a=rsa-sha256 header.s=default2212 header.b=DH5fpMNj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:
	Subject:To:From:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=avtgY+s/pUSGAgM3h+Jv7vucCVpoOEHdJn0L4FRRm7g=; b=aasln14wJWY/zb
	1iltz/qnoKlYuhxg3awANwvRZSjQ9cktoOyVNEe9YxTGS1tP0bIKu7Z9sRboF6m812D8BACziTCS2
	Ovtm/mn3UJcA3F4aJORC4GVc+VnwQSuzuNm3CbwFu7RzKVT1lRK6c0moSge8qNqN+ElXMLdj6WM++
	UaaNfo2vuHWJHlZsoeCjWHFujwynygzOjy4R5F1SAhRd7fp8L6VItLaohlLG47nOFjsrksBcqxlh4
	E3v2/ZwOt9UUWXZIc579tWdbS38epHiQTdvFUKb2l73egGY0Id0KgjfJy8hgg+m2IN3MoKTfbRB7y
	FTKmWTFWvKkYSWnwgrgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarGk-00000008aWc-3kEN;
	Tue, 08 Dec 2026 09:13:54 +0000
Received: from www522.your-server.de ([195.201.215.122])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarGh-00000008aVi-07ld
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 09:13:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=folker-schwesinger.de; s=default2212; h=In-Reply-To:References:Subject:To:
	From:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:Mime-Version:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=avtgY+s/pUSGAgM3h+Jv7vucCVpoOEHdJn0L4FRRm7g=; b=DH5fpMNjA0dxhUnVYgoENOxeM/
	QU8ikITBvorayRzFgbd3FWy4Fv4mRj9TTy5UFALiAKtCGcLGq3EqKWymD+gGeV9fZQd8S0sY1P6OL
	CrT5T7hMIeyHOC7d08UpEJw/msvvrVUzrqcb7hIMB1kBBmx4RPWxrgOI26NAOGSbJUOuzfq0wWDt/
	sptWau2aor270Dj6YufbFtlCxkhvGK4OgaHuGLZDH3PKMmVC5yTQx5nL4qqQccF2nxREoNdiegriw
	/v3j3WRHp5bf3+wka02OLLTlmIhqukRnxt37jLp7Ma/6MyaQ8m9rt0V2XroxCBFGGIbh3A3MoBqKq
	FFrS2snw==;
Received: from sslproxy08.your-server.de ([78.47.166.52])
	by www522.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <dev@folker-schwesinger.de>)
	id 1xarGY-000P1e-1Q;
	Tue, 08 Dec 2026 10:13:42 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy08.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <dev@folker-schwesinger.de>)
	id 1xarGX-0005Ie-2Y;
	Tue, 08 Dec 2026 10:13:41 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 09:13:41 +0000
Message-Id: <DNF8IMC381EI.2ARU9JI83MZIE@folker-schwesinger.de>
Cc: "Frank Li" <Frank.Li@kernel.org>, "Michal Simek" <michal.simek@amd.com>,
 "Suraj Gupta" <suraj.gupta2@amd.com>, "Radhey Shyam Pandey"
 <radhey.shyam.pandey@amd.com>, "Alex Bereza" <alex@bereza.email>, "Tomi
 Valkeinen" <tomi.valkeinen@ideasonboard.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
From: "Folker Schwesinger" <dev@folker-schwesinger.de>
To: <kernel@nullptr.com>, "Vinod Koul" <vkoul@kernel.org>,
 <dmaengine@vger.kernel.org>
Subject: Re: [PATCH v2 0/3] dmaengine: xilinx_dma: Fix AXI DMA descriptor
 ring ordering
X-Mailer: aerc 0.22.0-47-g11dda97675fe
References: <20261115-xilinx-dma-work-v2-0-681ed00c15a1@nullptr.com>
In-Reply-To: <20261115-xilinx-dma-work-v2-0-681ed00c15a1@nullptr.com>
X-Virus-Scanned: Clear (ClamAV 1.4.7/28205/Tue Dec  8 07:27:31 2026)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_011351_363496_835ADB6A 
X-CRM114-Status: UNSURE (   9.50  )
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jeff,

On Mon Nov 16, 2026 at 4:43 AM CET, Jeff C. Jensen via B4 Relay wrote:
> No client in these tests uses the dma_vec path, and the vendor kernel
> lacks 607869003479, so the dma_vec path and the transfer chaining that
> commit adds are build-tested only with these changes.

I tested the series on two different Zynq-7000 boards, each with a
different AXIDMA configuration (see below) with an IIO DMABUF client,
going through xilinx_dma_prep_peripheral_dma_vec() with transfer
chaining, covering the S2MM path.
My tests did not find any regression: every test passed with and without
the series, with the same results (data integrity, transfer
performance).

Kernel:

Linux 7.3.6 plus our board support and IIO driver, with no changes to
drivers/dma/, drivers/dma-buf/ or the IIO buffer code. It already
contains cee9c863ee68, 7ed1e3070c9b, 38433a6fdfb7, 607869003479 and
aa99c4d1d63b, and its xilinx_dma.c differs from v7.4-rc1 only by
5f677afc9567 ("Extend metadata handling for AXI DMA and MCDMA").

Boards / AXIDMA setup:

Each board uses a single AXIDMA S2MM channel in scatter-gather mode.

a) Zynq-7010, 32-bit DMA data width, sg-length-width 26
b) Zynq-7020, 128-bit DMA data width, sg-length-width 23

Client:

The client uses an IIO dmaengine buffer with up to 4 in-flight DMABUFs
from the linux,cma dma-heap. The CMA heap maps each DMABUF as one sg
entry, so every transfer is a single dma_vec entry that the driver
splits into segments.

My tests did not cover the slave_sg_path, the system heap (several
dma_vec entries per transfer), MM2S and cyclic transfers. Even though
patches 1 and 2 were applied, the client does not exercise the code
paths these patches touch. So sending only a Tested-by for patch 3 in
reply to it.

Thanks,
Folker


