Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0758606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=27Cy9w8A;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tuw4EJbr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/7Dnbs7nyCiypi0eyQyORD/B22Mx30XVQ36CXLbRm9A=; b=27Cy9w8AA6ItHz
	6hb75zBZ4OnwDMuH6DsXoJW09j1WW0BoGKxJRsTLxcKIlrbOVIEkChIKGfLG1ggPE0HSnGdxBMFgd
	qtwJDYnqLGporjRlVdzvJxxn5o1vVhuVo2T4jmzzigqJcIUMuI0gTHj0phz+zkBbHspuRILx/twyw
	nD+2fprjDbmJEzukAPF7dZVdDuv+RD8JwevvcCWWOuGyvWyXirKAuq1xrtRlmn/2ck1z31wHBu9kc
	14kWMdWzRgsOR4pG/NXXN1vDP0vF1vDBH5y4JrtT9CwVOikn0vhYm0sqWezRCMV3QiwbxlZ1fah8V
	A4dleX+wR/XCUGH2jZ7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgqp-0000000FvW5-1zpk;
	Thu, 10 Dec 2026 16:18:35 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgqn-0000000FvVf-1Qcq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:18:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8BE3562862;
	Thu, 10 Dec 2026 16:18:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD9E71F00A04;
	Thu, 10 Dec 2026 16:18:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919512;
	bh=/7Dnbs7nyCiypi0eyQyORD/B22Mx30XVQ36CXLbRm9A=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Tuw4EJbrl0hEzveAfy5krKQmocodHXN/5iXoTJnkYatAK9OA6/zoWm91dvxvS8WPa
	 /o1cg9Q7MtjjKSdLyrYbZM5prr8oUBAIS3TVdeNMavadSHQrWLAqjRT/f6Fn/VfiT1
	 ebSsRSsBH1x17MNMUwKQilZU4V7VrCj+u3i5hsn2a6ajn+akeFQk0Xz4BNiuZ6dOj0
	 qQUXxao//nLjJq25iAA6g4u2I2Z+Ww4utrWynJV731ItnRoiu1p2wATVI7/WAFJQnd
	 cJSmc2xod+eX0ACKcN39TdiBLSLqHWTPgYUWEznkTEx6N1LxYOPOT/0svPQGxOBnNZ
	 suhwBWgRMuAOA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: lpieralisi@kernel.org, kwilczynski@kernel.org, robh@kernel.org, 
 bhelgaas@google.com, mcoquelin.stm32@gmail.com, 
 alexandre.torgue@foss.st.com, Christian Bruel <christian.bruel@foss.st.com>
Cc: linux-pci@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, fabrice.gasnier@foss.st.com
In-Reply-To: <20261208165239.962501-1-christian.bruel@foss.st.com>
References: <20261208165239.962501-1-christian.bruel@foss.st.com>
Subject: Re: [PATCH] PCI: stm32: Skip polling L2 acks
Message-Id: <179691950823.831185.5952318143387312296.b4-ty@b4>
Date: Thu, 10 Dec 2026 21:48:28 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 08 Dec 2026 17:52:39 +0100, Christian Bruel wrote:
> STM32 PCIe does not support L2/L3 Ready, so the poll is not
> meaningful here. Thus set skip_l23_ready to skip polling the L2/L3 Acks.
> 
> Similar issue was addressed on imx6 platform:
> https://patch.msgid.link/20260114083300.3689672-2-hongxing.zhu@nxp.com
> 
> 
> [...]

Applied, thanks!

[1/1] PCI: stm32: Skip polling L2 acks
      commit: 2ddd65d9def51ed743266ee94bcb2892e77bcc9e

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



