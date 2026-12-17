Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52DC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 07:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kJAhIZL9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Wpoj0g3sjuNxs4vgfK3vPoLsXWZFqdIZuqVdJRBt3LU=; b=kJAhIZL9c7PuQF
	JNqDmFgypqxhXd/gtsobGQEY/SpmfcwSJQfqAtjQdn5gL+BTieVV+oE//TFWBe+HZnUzZp3VU3YOZ
	vUetofvCKkL6iQNp5z6jPLCPweRiSW1+Q8CwghJPPVtwF/m1nRmTfYQ13+1k+9hixD9RceJxcwde5
	2NiWIc7788oIZ3MHwRmJwdJapPwgMPO3659c02jIAcopYyRIfP3yuFh/y0AvyogRVJJyMZMWnDdsb
	+kKwM5MjupM1C5FreYBS5H/1tQCq6z1HcMa2UIyVv+C+IzkP78OT+NWvc4Cle+Wx7d2jXDi4caMRM
	Om0Ymd8YfIwXCQlFMwLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5YP-0000000FuIu-1b0Z;
	Thu, 17 Dec 2026 07:05:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5YO-0000000FuIg-2BY3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 07:05:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D4F0640A22;
	Thu, 17 Dec 2026 07:05:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DCC61F01564;
	Thu, 17 Dec 2026 07:05:24 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] PCI: dra7xx: Remove the IRQ domain with the root
 port
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: vigneshr@ti.com, lpieralisi@kernel.org, kwilczynski@kernel.org, 
 mani@kernel.org, robh@kernel.org, bhelgaas@google.com, 
 linux-pci@vger.kernel.org, s-vadapalli@ti.com, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261209141353.53963-1-liguangshuo@mail.sdu.edu.cn>
References: <20261209141353.53963-1-liguangshuo@mail.sdu.edu.cn>
Date: Thu, 17 Dec 2026 12:35:20 +0530
Message-Id: <179749112038.62896.14903761293600743102.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=940;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=GoWQO65eQmJ5KG0SNOvxDtC9/+B3bk2+XI27QHQB5pI=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrI4mzmNIL85ro6hNRvxw5tMMTMPt39QpQIJU+w
 nWlXaXejOiJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCayOJswAKCRBVnxHm/pHO
 9X7oB/0fAkIofg2vJZEy0a1nJN1/C1XlpRRl5mwSoeAzHztVPDU+z0/2K/lYctTUhIOCSVJoMxY
 nRBYVWVVOUZHwKCbBmbohjxeD2fqPxRKtnmRdo0gC3OTMFmQpZlHr8FKH25YeMqkZDHTsz/SdHW
 hSGWm0/qW+MJYmAbVrA829vd3DJi4qrs+LRKaKNmaAGwKQtUawodAwBL78TpRjbbUh4V3iaQePU
 EUluwkOzj4ANgfdEIQXGyVTSKwwmzjzbD/8QdAFmnvPghSgWp6WKFCK4Nq6l5slrx53S4+Y7ciM
 vu/5uMLEOTH8m8s0/NZBVB9byAt9JotPAwZGOM7B1gNNVNpW
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-09 22:13 +0800, Guangshuo Li wrote:
> Failed probe and driver removal can leave the chained handler and
> INTx domain pointing to freed controller data. Install the handler
> after creating the domain in the host init callback. Remove the
> handler, mappings and domain in the matching deinit callback.
> 
> Tear down the controller on removal before powering off the PHYs.
> In endpoint mode, stop the link and notify the endpoint functions
> before deinitializing the controller.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 47ff3de911a7 ("PCI: dra7xx: Add TI DRA7xx PCIe driver")
> Fixes: 9a5595ab21a9 ("PCI: dwc: pci-dra7xx: Fix MSI IRQ handling")
> Fixes: 3b868d150efd ("PCI: dra7xx: Make it a kernel module")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Please see https://docs.kernel.org/PCI/controller/pci-controller-drivers.html#remove

- Mani



