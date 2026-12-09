Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D0BF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ev/d6LiA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=prD8iGtltHATV6/ww2k9RjZoktXjDreFb1SEp0eIS14=; b=ev/d6LiADaDbAH
	YRJPrshAc6V6tLrCAfpctzhwnoosPlMhX4j+o6ErxxV8UVVXpeZlgzyNqw6vBKXqBaWZQspG6Dsb5
	aE+F6o3uv0xyuGlJ+uKHPKBDxdbaka6cJh8chQ/xmJtxIR4xaxAkIpOH++TBe7L1e/0b9c9vD1b1d
	v5AmV1kJ49JgGYY0Bjtw9RxJyqOscwjoIpADeCxv8b1kieF+nIRAmOAVaxsUOJOGKgPHJqZgagXTF
	BmtBlqJUgT2YVUhCWplZ7xxIhkdOFqXQuA5dDiHPca+GS+itJ/Blm0QRjqYhf/bAWYHy65L1LXzxg
	JVfcf3rvF455aPnL3THg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbL4e-0000000CnMe-0djN;
	Wed, 09 Dec 2026 17:03:24 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbL4d-0000000CnMF-1Ydk
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 17:03:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A7BE7423CF;
	Wed,  9 Dec 2026 17:03:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0D5A1F00A07;
	Wed,  9 Dec 2026 17:03:20 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] PCI: mobiveil: fix device node leak in
 ls_g4_pcie_probe()
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Yuwei Chen <2522445001@qq.com>
Cc: Hou Zhiqiang <Zhiqiang.Hou@nxp.com>, 
 Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <tencent_ACBAB383CAF35D4851FC14E0EA5BB7649208@qq.com>
References: <tencent_ACBAB383CAF35D4851FC14E0EA5BB7649208@qq.com>
Date: Wed, 09 Dec 2026 22:33:16 +0530
Message-Id: <179683579693.82809.12750561935570257663.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=583;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=OWLnugU5VbdfAih2u61M5YcypzSsCSc64h2krwTwuEM=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGYnXKGf+xPYDVeOlhz+qWWXN8oXhdOha9V3zK
 9GF+trZS0mJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxmJ1wAKCRBVnxHm/pHO
 9X6ZB/4i4ULf1+dX+1ISbI6QneMDqkoFJsP7IQ3D5lHp8Z/qPbBEX0JkOl7wgocyFOLbWX/hpDK
 bH+qjjufHexRW0SnAdhPXffALRM5OuoUezNU5qcK+xps/kr5j86vPZ2I7UbR8C0WDk06yACMjcg
 yEZwhOibTfO6XiAia47YAfkpKjalgmin+DqYV4w8OtcNE5gc4DUjXWX3hyixIemCx5SDHk2a9/4
 sAtA4yeh71wmhm11SGDx2+Wob/MSHEs6AuI3A4/pLjZ0ktAgqMUsmsa06tsqGFbNCuez2r5aizv
 nWUZNJnHixJwUsap4EgC9ytca6ugnS3K76nIs0Rm3PMuTW4f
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-03 11:56 +0800, Yuwei Chen wrote:
> ls_g4_pcie_probe() calls of_parse_phandle() on "msi-parent" and uses
> the result only as a NULL check. The node itself is discarded, so every
> successful lookup leaks the reference.
> 
> Drop it after the check.
> 
> Fixes: d29ad70a813b ("PCI: mobiveil: Add PCIe Gen4 RC driver for Layerscape SoCs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuwei Chen <2522445001@qq.com>

https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/commit/?h=controller/mobiveil&id=4c29bf8cbbb9cf34b7a4ad112448125cae71aa75

- Mani



