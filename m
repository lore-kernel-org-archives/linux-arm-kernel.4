Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC0A606C862
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 07:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A+COq9ii;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoZwteFl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ilBcneYh7n4xwHk4GKmVoSutQuUXgXCRC/Ixj2AU6iw=; b=A+COq9iiFu1YDe9f+ApXwlCgyf
	7IPAmMrq5W8rRsdB1sd5be3ytbUv4CR3m/N94gB6HskIlMxaDjm/Usk2tZwUbtyi1PGyCU18AfRvW
	YGiS9D9BlCmvQydnYJPoueEi2Sx7A8mDnMUO2IkVUzSx3+R1zjewGjNxTXXn9w6Z7BuqKK94MH+GM
	kAQqbkjr8146WFlCWW/u+6q8s/t9zp/sIDfTVtePKAvUBEsCTKfWD4Y5LNQOyxFyAVQqe5v5Qfg3j
	hO2GxGyJnpfRCUnahVEVoVkA88C7bJs2sp68jD0wz2aZ8/bsuceRwYTCXZj20TZFEooNyuli5MsRb
	TV2KwYxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYCD-00000007OC7-1WiN;
	Mon, 21 Dec 2026 07:52:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYCB-00000007OBd-3gsu;
	Mon, 21 Dec 2026 07:52:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A1180447CE;
	Mon, 21 Dec 2026 07:52:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE4161F008B4;
	Mon, 21 Dec 2026 07:52:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839555;
	bh=ilBcneYh7n4xwHk4GKmVoSutQuUXgXCRC/Ixj2AU6iw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CoZwteFl8HyoVFH4lZegjsKTIzdhHB9WeWHlQOvGKGtPGJEIw7RSx+iwmdcoO1NSI
	 zDYjR3VEbTtkRfF2+bwTN8wwLgvwry7zvYWgJIYICQhITnMubYHg1mNlQC6u1tcPOD
	 DYliIjxcXj+KwE1yzTWvYT+sQq2c6s+4vbDr8yhgePj1Ge0SHZsvc46M5XxABcfDlV
	 zQSVvqb5u4DTty8ENMPeSfXgMwf4x5R5gDsa1ENOiJqLp3If+rCD5GeFMl7S/mrl4X
	 o35VNk0dOpWTEVUQIjZFDQnMQPNyudbHPZUhMpvSqJq7EXbKCMZkjMHZNlUTLcQj4C
	 7HQqEi4nwFOXQ==
Date: Mon, 21 Dec 2026 08:52:32 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Midgy BALON <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
	Heiko Stuebner <heiko@sntech.de>, Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
	Simon Xue <xxm@rock-chips.com>, Jiaxing Hu <gahing@gahingwoo.com>, 
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v9 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core:
 Add RK3568
Message-ID: <20261221-colossal-mini-ferret-df4e24@quoll>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
 <20261220231308.40951-2-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261220231308.40951-2-midgy971@gmail.com>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 12:12:56AM +0100, Midgy BALON wrote:
> The RK3568 carries a single core of the same NVDLA-derived NPU IP as
> the RK3588.  Add its compatible.
> 
> The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
> only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
> bus-idle are already handled by the RK3568_PD_NPU power domain, so no
> rockchip,pmu phandle is added to the binding.
> 
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: Midgy BALON <midgy971@gmail.com>


Please finally fix your threading.

Do not attach (thread) your patchsets to some other threads (unrelated
or older versions). This buries them deep in the mailbox and might
interfere with applying entire sets. See also:
https://elixir.bootlin.com/linux/v6.16-rc2/source/Documentation/process/submitting-patches.rst#L830

If you used b4 like modern tutorials ask you, this would not be a
problem.

Best regards,
Krzysztof


