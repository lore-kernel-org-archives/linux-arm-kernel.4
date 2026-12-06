Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD76606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 14:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uvE/6y6r;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=k8tURcH3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2UcjLzZydRnGt3vEc/o+esIn0CM/yNJv/kpdqU37miQ=; b=uvE/6y6r4m0wFk
	ONFFt726Km8eQKAGYzisTbZGHlcBcpGk/JSBZrn42qvz0PWOftQlt1kBIZNRREm0hoHkVxx6GqL7n
	R9TiyPIoUwf5fsyL5l9/WiAfPC38tTt9QuX8Gu4SegHZ1IZ23H7N7nOVbKWqb1gR1kEqdkTf9K7ws
	lcM8RztSiuIeZX0/HO50aWSdAhn18t5as3IJa7ECw0gd/p6Af8vL4xsHhFBIqrNI2+g8WCrE5hqg7
	Y+bw5zMsz3yCns0BbK5V3aSfRIJl3LujbqrExo7qH3OrxLvkt3j6UDuvApeIvgq8qIqw0puB7QOZ6
	ekDolocR6C7a/MzaCVqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaDSE-00000003g78-3MC5;
	Sun, 06 Dec 2026 14:43:06 +0000
Received: from sender6-op-o11.zoho.com ([165.173.180.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaDSC-00000003g6O-1oVm;
	Sun, 06 Dec 2026 14:43:05 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796568176; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=hDtBhk/Q8Zg+aAVSYJR0fCmEWiYeHl+eACrfPdtyl8Oythi3dL7ha2AIyXi2ipIGCUTkiEzDlfv4lhs1Pouq4nAXVQTcCAwpO6LYzz7LRlUZYlF4AEMBs3SL1oIl9jgG6ylo2mrjdwFoF9kLaRYWao1ZiC5sT1D2eGO/bshaTKs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796568176; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=2UcjLzZydRnGt3vEc/o+esIn0CM/yNJv/kpdqU37miQ=; 
	b=FQMoxinmtHk15+YLRQOXUBG7wq2jp8zhuG7ifKOBsYw3yRc0BAuGWLgjoyto0Hryg6gk6KfSDTqcLRRwWmFZjOlSCYKn+C1fiIcVlFy/3K/L0TqpWkZvOJQOYvkmJIJBFbtnphdIhBsxWlw1ejWZFbKTA3ds/CP7dNKGDCoNvWU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=benjamin.gaignard@collabora.com;
	dmarc=pass header.from=<benjamin.gaignard@collabora.com>
DKIM-Signature: a=rsa-sha256; b=k8tURcH3e3ijqzzKGrLfaFM1gQoMQosJ34fYJfR5JR7E8PnQB48zxqHUir1qVODyjTFRG/ygR3Ka7VmOfzHilt1p1uTiJS2G1EFG3ESCIp5g1+D3VoJBsa0N1a6jGhMwzSc7WL68lY5jvgA+W1tIEpNTttyo4u/StwBW3bGz4KA=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=2UcjLzZydRnGt3vEc/o+esIn0CM/yNJv/kpdqU37miQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796568173655195.08523261636594;
	Sun, 6 Dec 2026 06:42:53 -0800 (PST)
Message-ID: <aa19d9be-5490-46df-89a6-b203fc38eb6a@collabora.com>
Date: Sun, 6 Dec 2026 15:42:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: verisilicon: av1: Set the monochrome flag
To: aiyengar1990@gmail.com, Nicolas Dufresne
 <nicolas.dufresne@collabora.com>, Philipp Zabel <p.zabel@pengutronix.de>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Heiko Stuebner
 <heiko@sntech.de>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261205-av1-mono-flag-v1-1-ed0773444996@gmail.com>
Content-Language: en-US
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
In-Reply-To: <20261205-av1-mono-flag-v1-1-ed0773444996@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_064304_527140_074A6B85 
X-CRM114-Status: GOOD (  16.90  )
X-Spam-Score: -3.1 (---)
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Le 05/12/2026 à 13:18, Arun Iyengar via B4 Relay a écrit :
> From: Arun Iyengar <aiyengar1990@gmail.com>
>
> The decoder's monochrome flag is always cleared, so a 4:0:0 stream is
> parsed as 4:2:0 and decodes to garbage. Set it from the sequence header.
>
> Fixes: 727a400686a2 ("media: verisilicon: Add Rockchip AV1 decoder")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Nack.
If you want to improve monochromatic support you should add a grey pixel format
before and make sure the driver only enumerate it when V4L2_AV1_SEQUENCE_FLAG_MONO_CHROME
is set.

Regards,
Benjamin

> ---
> Tested on an Orange Pi 5 (RK3588S) with fluster av1-1-b8-24-monochrome
> and av1-1-b10-24-monochrome: luma is bit-exact (was wrong). The chroma
> planes of NV12/P010 are not written; a GREY format follows separately.
>
> Developed with Claude (Anthropic), which wrote the code and the commit
> messages. I reviewed every change.
> ---
>   drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
> index f143df99cdb5..6c8c3f7de2dc 100644
> --- a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
> +++ b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
> @@ -1259,7 +1259,8 @@ static void rockchip_vpu981_av1_dec_set_parameters(struct hantro_ctx *ctx)
>   		hantro_reg_write(vpu, &av1_force_interger_mv,
>   				 !!(ctrls->frame->flags & V4L2_AV1_FRAME_FLAG_FORCE_INTEGER_MV));
>   
> -	hantro_reg_write(vpu, &av1_blackwhite_e, 0);
> +	hantro_reg_write(vpu, &av1_blackwhite_e,
> +			 !!(ctrls->sequence->flags & V4L2_AV1_SEQUENCE_FLAG_MONO_CHROME));
>   	hantro_reg_write(vpu, &av1_delta_q_res_log, ctrls->frame->quantization.delta_q_res);
>   	hantro_reg_write(vpu, &av1_delta_q_present,
>   			 !!(ctrls->frame->quantization.flags
>
> ---
> base-commit: fd568e1139cc43b39fad1108463d1f7681d82ce2
> change-id: 20261130-av1-mono-flag-d6f4a2a921be
>
> Best regards,
> --
> Arun Iyengar <aiyengar1990@gmail.com>

