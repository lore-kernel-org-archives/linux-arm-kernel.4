Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78AE606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TplMsEGZ;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=QYyR2Thv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EaseShpPqAeLrfIxuQ1amYCBdPEkdsXk8TatsqaPR3I=; b=TplMsEGZutz1qL
	NI133GBXEXUOuxnz51KrLt/27UOrcNB+ttIUQ2DeZoVG+jXMZYebhiv5vScpBFUFgkhsuj7JH0JI2
	K8ZHzvcD/PZcQOZleoDtiaM6qVHJB0M0zW2TAGKsWGbAiCudYTMxHGanBPsZWCqanVKFmsMJqdPBw
	EL1Ib2Nx31iHnOwMDbvLBPXaw9boqtyc/f6dBn/Ic9fNDKh/hVgF8LYdrtm471W87PRumy/aADqlM
	ls+m5KZtfEM6sW9AZvyZi8fFUncxlGOryfvoeaVRqJTIR0JMg8KacBQkfx3PADXHmZm9sKALqlkgd
	O814QM5VrKDEggN3rf+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6BQ-00000005e2H-02m7;
	Mon, 30 Nov 2026 18:33:00 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69o-00000005cwZ-13SZ;
	Mon, 30 Nov 2026 18:31:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063478;
	bh=BjPiqxBa691hSE9a06CmbrQMsTI7ftNK+54xZdTBkUo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=QYyR2Thvf9GmLg5uYfX/RCssCHWx/jucYVJ7k41ecgVCDpsCFI0S6M0xAah/Js/QT
	 43va1Ycjq6U+Q3+ZS6MyaHzX3v+op6XpU5K5Agl/qcqosWd3oBs6GFqKBU50YdvwzG
	 qD6TQ0D/H7I01M8mpMabfI++D/sZkyrY4ZKFXpa9g8uDMOYbY0R1subLQsWtJKu3o/
	 gWwyMMB52mD5jCffg5e633+fV9kHpNEzfDRAd8tQuZdvkinfSVZWigXe4sQa48y8en
	 rfsol8LD2CsYjnIm5AW4QM/FTvVmu3vfdd0HTpVSistd7EiLE0Fx5+4l2ifi5gRoi4
	 WW+VUXpJXJIUw==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1BF1817E00C4;
	Mon, 30 Nov 2026 19:31:15 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Sergei Khomenkov <shomenkow@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Frank Li <Frank.Li@nxp.com>,
	Tharit Tangkijwanichakul <tharitt97@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: verisilicon: suspend the device before unregistering it on remove
Date: Mon, 30 Nov 2026 13:29:49 -0500
Message-ID: <179606297690.348956.16111529728706984298.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261106-hantro-remove-v1-1-d0a4678886d7@gmail.com>
References: <20261106-hantro-remove-v1-1-d0a4678886d7@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103120_490606_130636FB 
X-CRM114-Status: GOOD (  10.02  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 06 Nov 2026 12:04:56 +0300, Sergei Khomenkov wrote:
> The clocks are enabled and disabled by the runtime PM callbacks.
> hantro_remove() calls v4l2_device_unregister() and clk_bulk_unprepare()
> first and only then pm_runtime_dont_use_autosuspend(), which suspends
> an active device right away. By then v4l2_device_unregister() has
> cleared the driver data (it points to the v4l2_device, the first member
> of struct hantro_dev), so hantro_runtime_suspend() dereferences NULL.
> 
> [...]

Applied, thanks!

[1/1] media: verisilicon: suspend the device before unregistering it on remove
      commit: eb5d5b9fb4ff6a235896c000f4758d764306ebfc

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

