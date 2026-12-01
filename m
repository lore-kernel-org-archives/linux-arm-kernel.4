Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDEF606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JelmY5vv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=h62EuWi5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LDN3q+g2db5nsQeAX54RyeenFS0QpTJ6ME5QS8mUzDM=; b=JelmY5vvwEk4Uc
	Q8AFy3Mj7JR8+CutFXy2DkMpALReXdnDXncoGq5+I0Bk5D/Wq9UPBVzASoAYggttuZrhbU/5XoC+Y
	dCyzY8+LjFbaGnh2Ecey59UYMQzsdGdq01d+n/w199xJT82bFo8DLr/rjb4xB2uIVWSkm9XIVflaL
	57kQXbfHl7NxhRZCI6GfsloSW+eNIELCEKzS+yjpK/n1lV/mPPop3wNq7h52h3DFB5n/Zb5rKC4Ut
	99dboUZnr4hm/HS1nhbfgimWjRdb5DCKP7d9kqIGREd5zY7OlmEQ47bsxjSg7q1rxmVm5p2ZkkDIq
	B4H6vZ8Ai2NhWJRh0cAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPMy-00000008TEj-2a5u;
	Tue, 01 Dec 2026 15:02:12 +0000
Received: from sender5-op-o11.zoho.com ([165.173.182.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPMt-00000008TAe-09gV;
	Tue, 01 Dec 2026 15:02:10 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796137319; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=lm/chbWzPzsp/4wYyuwVzkc5nB2cAxO3KuGKfgvOR9nqjRbprOf4NDa6YFRJdbA1Gn3/9tI50j9/V4fniBrzUcPaYcezRMOC7RfFm53PKKWr9Z+lKEpCffakW95ELtpkfL0YtlS+lLxOpm3CLflWnNha8Cpys3h8p1xB9N7TJ5U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796137319; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=LDN3q+g2db5nsQeAX54RyeenFS0QpTJ6ME5QS8mUzDM=; 
	b=AnqI31l4Wee0GBBqnAJrCNSO11xt88PjMAn0qVGktlwrFDtlIc2xvZC/f/QwTtopXGPHtIlTNYbZNUReRmXE2P6kcye6v/ujGRI0PjND5IxFy8ayFcNjxnvEt9WNIJ0RoNy+SdE56ezShYFLloNIMxT7zi6Zsn58Y22aBNl/m1E=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=benjamin.gaignard@collabora.com;
	dmarc=pass header.from=<benjamin.gaignard@collabora.com>
DKIM-Signature: a=rsa-sha256; b=h62EuWi5SOALjtcHNlCPqfEmYyybIjB6jJNYzmwVhhOCjNT3KNsyQn0w7YpEd/q4Yl8f9C5O9JlePXO71J6n7Hb9BavaEGmUmOnlVH2JG2z14+rD3yrRZ+kGQL9ifgwNQpD9FcUCMmrYo936HrXVRZ4X6rcAOV56GYhLM4KlXoA=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=LDN3q+g2db5nsQeAX54RyeenFS0QpTJ6ME5QS8mUzDM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796137315715389.57474457209366;
	Tue, 1 Dec 2026 07:01:55 -0800 (PST)
Message-ID: <11818069-341b-44df-8810-7c539c7e4c85@collabora.com>
Date: Tue, 1 Dec 2026 16:01:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: verisilicon: av1: Fix the reference scale register
 order
To: aiyengar1990@gmail.com, Nicolas Dufresne
 <nicolas.dufresne@collabora.com>, Philipp Zabel <p.zabel@pengutronix.de>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Heiko Stuebner
 <heiko@sntech.de>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261201-av1-ref-scale-v1-1-f0a1002cd279@gmail.com>
Content-Language: en-US
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
In-Reply-To: <20261201-av1-ref-scale-v1-1-f0a1002cd279@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_070208_906875_9946BE5E 
X-CRM114-Status: GOOD (  13.93  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Le 01/12/2026 à 08:28, Arun Iyengar via B4 Relay a écrit :
> From: Arun Iyengar <aiyengar1990@gmail.com>
>
> The horizontal scale field is bits 16-31 and the vertical one bits 0-15.
> The driver wrote the width ratio into the vertical field and the height
> ratio into the horizontal one, so references whose width and height
> ratios differ were scaled with the wrong factors.
>
> Fixes: 727a400686a2 ("media: verisilicon: Add Rockchip AV1 decoder")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Reviewed-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>

> ---
> Tested on RK3588 with five libaom streams whose references scale
> differently in x and y: bit-exact with libdav1d, wrong before.
>
> Developed with Claude (Anthropic), which wrote the code and the commit
> message. I reviewed every change.
> ---
>   .../verisilicon/rockchip_vpu981_hw_av1_dec.c       | 28 +++++++++++-----------
>   1 file changed, 14 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
> index f143df99cdb5..3dcbd8095938 100644
> --- a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
> +++ b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
> @@ -86,44 +86,44 @@ rockchip_vpu981_av1_dec_set_ref(struct hantro_ctx *ctx, int ref, int idx,
>   	case 0:
>   		hantro_reg_write(vpu, &av1_ref0_height, height);
>   		hantro_reg_write(vpu, &av1_ref0_width, width);
> -		hantro_reg_write(vpu, &av1_ref0_ver_scale, scale_width);
> -		hantro_reg_write(vpu, &av1_ref0_hor_scale, scale_height);
> +		hantro_reg_write(vpu, &av1_ref0_hor_scale, scale_width);
> +		hantro_reg_write(vpu, &av1_ref0_ver_scale, scale_height);
>   		break;
>   	case 1:
>   		hantro_reg_write(vpu, &av1_ref1_height, height);
>   		hantro_reg_write(vpu, &av1_ref1_width, width);
> -		hantro_reg_write(vpu, &av1_ref1_ver_scale, scale_width);
> -		hantro_reg_write(vpu, &av1_ref1_hor_scale, scale_height);
> +		hantro_reg_write(vpu, &av1_ref1_hor_scale, scale_width);
> +		hantro_reg_write(vpu, &av1_ref1_ver_scale, scale_height);
>   		break;
>   	case 2:
>   		hantro_reg_write(vpu, &av1_ref2_height, height);
>   		hantro_reg_write(vpu, &av1_ref2_width, width);
> -		hantro_reg_write(vpu, &av1_ref2_ver_scale, scale_width);
> -		hantro_reg_write(vpu, &av1_ref2_hor_scale, scale_height);
> +		hantro_reg_write(vpu, &av1_ref2_hor_scale, scale_width);
> +		hantro_reg_write(vpu, &av1_ref2_ver_scale, scale_height);
>   		break;
>   	case 3:
>   		hantro_reg_write(vpu, &av1_ref3_height, height);
>   		hantro_reg_write(vpu, &av1_ref3_width, width);
> -		hantro_reg_write(vpu, &av1_ref3_ver_scale, scale_width);
> -		hantro_reg_write(vpu, &av1_ref3_hor_scale, scale_height);
> +		hantro_reg_write(vpu, &av1_ref3_hor_scale, scale_width);
> +		hantro_reg_write(vpu, &av1_ref3_ver_scale, scale_height);
>   		break;
>   	case 4:
>   		hantro_reg_write(vpu, &av1_ref4_height, height);
>   		hantro_reg_write(vpu, &av1_ref4_width, width);
> -		hantro_reg_write(vpu, &av1_ref4_ver_scale, scale_width);
> -		hantro_reg_write(vpu, &av1_ref4_hor_scale, scale_height);
> +		hantro_reg_write(vpu, &av1_ref4_hor_scale, scale_width);
> +		hantro_reg_write(vpu, &av1_ref4_ver_scale, scale_height);
>   		break;
>   	case 5:
>   		hantro_reg_write(vpu, &av1_ref5_height, height);
>   		hantro_reg_write(vpu, &av1_ref5_width, width);
> -		hantro_reg_write(vpu, &av1_ref5_ver_scale, scale_width);
> -		hantro_reg_write(vpu, &av1_ref5_hor_scale, scale_height);
> +		hantro_reg_write(vpu, &av1_ref5_hor_scale, scale_width);
> +		hantro_reg_write(vpu, &av1_ref5_ver_scale, scale_height);
>   		break;
>   	case 6:
>   		hantro_reg_write(vpu, &av1_ref6_height, height);
>   		hantro_reg_write(vpu, &av1_ref6_width, width);
> -		hantro_reg_write(vpu, &av1_ref6_ver_scale, scale_width);
> -		hantro_reg_write(vpu, &av1_ref6_hor_scale, scale_height);
> +		hantro_reg_write(vpu, &av1_ref6_hor_scale, scale_width);
> +		hantro_reg_write(vpu, &av1_ref6_ver_scale, scale_height);
>   		break;
>   	default:
>   		pr_warn("AV1 invalid reference frame index\n");
>
> ---
> base-commit: 95c189b26efb07257888ccf9d873a5c366aafbc6
> change-id: 20261201-av1-ref-scale-3d240f01b6db
>
> Best regards,
> --
> Arun Iyengar <aiyengar1990@gmail.com>

