Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C699606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p19/9Oal;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAMUtBn1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MPixeY1SEMqgi5FE8yxKCKAxE2tyW0yoBPgRxgkGMiM=; b=p19/9OalI/mneR
	JRlo82xai7qvqYQDNQ70uhQu4pTbSHWp4EYAMzXdxT0j6CmePDhgaD+Mx9ZJXxaZ+S6hpntSmhVlk
	hzSSiwYOc+AL7PeWnLG8AK3sJo0XvUpqCLRcTHyhSX0pulXbANgt2DldH78RxD9YksEvZlZfWdG2z
	SQ+JwZ1wnUKsdMojTmS0bEa5CEEFnvPtmJLfCGkAZ4oGlCiELjwS6w4Q3YnD8HEJqdK4rwkt7e5Yj
	UMuOgG5+SUjNkE6z6AOpPhuMQGJU6UtBeqcNwJxOyW8Wlylrrra2ih0u2bvgHaBHGfNEGHeZr7Tcf
	sXSweNb87aWeWT4bcHQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayYG-00000009kdB-30wz;
	Tue, 08 Dec 2026 17:00:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayY0-00000009kMP-06in;
	Tue, 08 Dec 2026 17:00:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C203C41AD2;
	Tue,  8 Dec 2026 17:00:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13501F00A07;
	Tue,  8 Dec 2026 17:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749211;
	bh=MPixeY1SEMqgi5FE8yxKCKAxE2tyW0yoBPgRxgkGMiM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iAMUtBn1Msmapwmc4rUtjnMbkVqzB2rd9myIVtzZv8hG9mVWLSpbqtUAPI3IG2GV3
	 1f9LDD6G6umvByJMMhUDOpiiklkLILL7FJjOT7J8dS8JLhljl/scrnxySiA7dizE0p
	 VXv3n/HwhtnqucKvwgfD+U1LeZQA5bNVnzCvyCB8dXXJBUK7Uxbt/i9c4gX3WuSi+S
	 yRnU5gNa910GlIpdmjuCATVHaOm7DWgSr+HsWh0DxqZdqqPfMogztebzyKW479qo/H
	 xmFMadJaVjXxeH2Dqx73d1U+WWAYiRO62f7fsHD8EjRGyssVFpdl1R7qD7miYNEJj4
	 ZsUzZFrFdxSSw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AAE3808236;
	Tue,  8 Dec 2026 17:00:11 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v2 0/8] Bluetooth: Fix 8 critical and high bugs across
 6lowpan
 and HCI drivers
From: patchwork-bot+bluetooth@kernel.org
Message-Id: <179674921015.1324336.17741084905133939596.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 17:00:10 +0000
References: <20261208115641.3436920-1-lee@kernel.org>
In-Reply-To: <20261208115641.3436920-1-lee@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, pzalewski@thegoodpenguin.co.uk,
 abhishekpandit@chromium.org, alex.aring@gmail.com, abo@medichon.fr,
 brgl@kernel.org, chandrashekar.devegowda@intel.com, chris.lu@mediatek.com,
 glennrubenbakke@nordicsemi.no, johannes.goede@oss.qualcomm.com,
 tedd.an@intel.com, jukka.rissanen@linux.intel.com, kiran.k@intel.com,
 linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
 luiz.dentz@gmail.com, marcel@holtmann.org, ohad@bencohen.org,
 sean.wang@mediatek.com, gubbaven@codeaurora.org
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue,  8 Dec 2026 11:55:51 +0000 you wrote:
> These issues were reported by Sashiko.
> 
> v1 => v2:
>  - Rebase onto latest next-20261207 (including bluetooth-next)
>  - Drop v1 patches 3 and 4 (superseded by commits ebdf7346596b and b8897792d795)
>  - Update disconnect_devices() to set entry->closing and cancel notify_peers work
>  - Collect Reviewed-by tag from Hans de Goede
> 
> [...]

Here is the summary with links:
  - [v2,1/8] Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
    https://git.kernel.org/bluetooth/bluetooth-next/c/8f4202b321b0
  - [v2,2/8] Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
    https://git.kernel.org/bluetooth/bluetooth-next/c/6e4c660e797f
  - [v2,3/8] Bluetooth: 6lowpan: Unlink devices without allocation in disconnect_devices()
    (no matching commit)
  - [v2,4/8] Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
    https://git.kernel.org/bluetooth/bluetooth-next/c/f74e13288321
  - [v2,5/8] Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
    https://git.kernel.org/bluetooth/bluetooth-next/c/82cff482ab11
  - [v2,6/8] Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
    https://git.kernel.org/bluetooth/bluetooth-next/c/418b134d3f6f
  - [v2,7/8] Bluetooth: hci_bcm: Avoid dereferencing freed device in bcm_device_exists()
    https://git.kernel.org/bluetooth/bluetooth-next/c/b0e9b26838bf
  - [v2,8/8] Bluetooth: hci_qca: Cancel memdump work items in qca_close()
    https://git.kernel.org/bluetooth/bluetooth-next/c/560aa6a0ab9d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



