Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD14C606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 05:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GehiPbdj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xffHe+w+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:References:In-Reply-To
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4TxnQmfwgUFGRMCBZWZakCk7WCdnbHuL1/Ly0Tdx5h8=; b=GehiPbdj+Mlf+08Zkh3xwJwRSU
	+GQHpzQcfNgdW0WNsFtDt2KeQzsT4VwND+RI9oJaaKYbkblfF/qO0GOLV+7Z4N9AgC4Z5qRKgeXDj
	VsjwzhC4YsSFqcknlkkNQkqfUHDSGNvSIoasPT/rmm5mY0C8W/7fw5htoP9q8w0G6WWdWiVkvh/1G
	M12DfOvRNLKVbQAnUHosy+hMBVT4CyypGNLCtYRVP4vDgONmKNvW5phySv5iqosh7xcmXDvrThTFc
	UF1eE8Xpaxloc9zKsO6Oj3gN9r+E+n18YS6V2AkqlC/TU3tYTPustD7K3brqbfHp4H1p1A52bA9Ga
	S9zO5e6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf9AY-00000005ibT-2jMe;
	Sun, 20 Dec 2026 05:09:14 +0000
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf9AM-00000005iZb-0MCe
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 05:09:04 +0000
Received: by mail-lj1-x22c.google.com with SMTP id 38308e7fff4ca-3bd18f1513fso18295871fa.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 21:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743340; x=1798348140; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4TxnQmfwgUFGRMCBZWZakCk7WCdnbHuL1/Ly0Tdx5h8=;
        b=xffHe+w+8MsWff1RVQcGVOtcHzrigmMQ5O6u/HmjM4cVO/Ew6H9oJvrbSm45p/3duW
         E8r3HDYIlcEFoT4pSLJcArgIkraSa04dGf1Mt1DI1HgIenCplUUQLMi1k07ok7gz13VA
         BmSw6Djv+7FV8sLY3YhzvgVU+HbB6LEHkth4dLJo+49a8B6PFHf1eeT5hAq/1P0wPQPU
         iXlKwCx91lSVsSSrGDhBvs6fZpTEoKr/V4fKGsOTIvuYiVyUsbbuJDxeLB3mfllxSUjZ
         QR7mAIbpYVzQFNQJzItM7JK5A6tLSsMYg/m1bUH8z65otpiDQ2b8Jp22hNSM8luZxmHs
         hUgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743340; x=1798348140;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4TxnQmfwgUFGRMCBZWZakCk7WCdnbHuL1/Ly0Tdx5h8=;
        b=j9L2kGWXaQMXWjSFq5krojDAF+BaFsZvS3dqgBr+ApxoYbySntm3QEeo0nhbGIFQPF
         qXtPWl7qw5u5uuntEaf2513rNngEv/unI/FQ274ggZxmpvZDXw2uwm1Ls8qNdYOl8juN
         /FDnp7R9W8zhqPqwOWqZM9vT6Ryr2I0osQbCHGa2AMa65k1JtM3zCA07XbcrDaY9cXPp
         TE9fIGmkI3f22NO31Vntpsbu7TmcA4iA2H+mtqMonFzTlnTTyy+zItGxgM18vvlar3El
         i4jgj5puMmb6j6v8hHVZ4A0+E9L95v77O0TrOrUUuI5wlBkiXkWKWYz7lxs4f0TvBpm2
         fUKQ==
X-Forwarded-Encrypted: i=1; AL+hErESSyHa8npAOUXYj/JlEQb6b9uDI/KD+9e27ujY9apeBKAHAtarEl7XMvOJtwlZmLa52p1W0NHcoxeSPRP6mCXA@lists.infradead.org
X-Gm-Message-State: AB4q+uGFjMcAT9tdU+4VWSeNn5JpkPTCiAjoo18j4MTXzTqbmTMA7W68
	PBXEENvrXiqj9jO+Rqy+aUmDp46MxhStq7p8CjcJZyrjs6xzj8YEeFNh
X-Gm-Gg: AZFdTZf1pzDerAl3QyF0ZEYCyosoNbTaNg2Z+4CqUYmxqToqNwjTk8VfX1j+nKwRfbp
	hYmT4DwhRb2eyej7M+Tt73rNKrp6NNTMgm6Tyu2JUj+sxnrrbBveAwlDIkiw4FJuXBuRrzShPyj
	8wcegaaA4WuhX13gDYrtNfdDKSRDs87H7ci4bBinQDQbusTft4MfpnXtdrGfR3PQa6luf8AY4ls
	2+bcNutc1SbgJmHSOuVRlIVQYVgwK4KvXIhExubIidOZ38BzayflSg/zQ8mgqHyJ8esSHXw1hOD
	BJ+V35kzYGdSVn0lEMnBfiPMfaWl8bVc66CXPYAJ0qXr0Aw0ivJSosJCeEiyr2GaYa58coz3qeN
	YCUv9kxPpMTuBLDpzyT3EaV4twe4Rw7Yah5YcnnTvcKYnMEVGZe0W+Rw5edzKdlKARPFCGER5/+
	r9/SfLT6Dm9BUSIKDsLEu0ttRueWekr7khakBuKr4Cb+Pnbzz/cQI84Fh40Vns3g/M28GhFjzEf
	S+G6rHdnuj+5HSNzeSpPIYICO4L5BvWKO665a1MxT7bAPWSRmyVKSJeMiAEyLYaEKti251W3hL8
	Lf96O1lIIQN80EOURpe6oFockwLqY6mvgxQh/GjM66LLwhqGHwBcTrNFt5vx7y39b6iZyutsX+s
	K
X-Received: by 2002:a05:651c:982:b0:3b0:29f7:f94a with SMTP id 38308e7fff4ca-3be7d952be9mr6854101fa.16.1797743339581;
        Sat, 19 Dec 2026 21:08:59 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada2e91sm9378011fa.12.2026.12.19.21.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:08:59 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linusw@kernel.org, p.zabel@pengutronix.de, ulli.kroll@googlemail.com,
 linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v16 0/3] Add Cortina Systems CS7542 network
 engine support
In-Reply-To: <20261219123827.0bca951a@kernel.org>
References: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
 <20261219123827.0bca951a@kernel.org>
Date: Sun, 20 Dec 2026 08:04:54 +0300
Message-ID: <179774309439.12.16081202466855276168@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_210902_269900_0BC02DD3 
X-CRM114-Status: UNSURE (   7.99  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jakub,

> Same story as the MDIO series, plus not sure if the sashiko review
> was already answered in previous iterations?

I missed replying to the v16 reviews on-list. Sorry about that. I'd
been working through the comments locally, so it wasn't clear which
ones I'd addressed and what remained open.

I'll hold both MDIO and Ethernet until after the new year and follow
up on the DT binding reviews. For Ethernet I still need to establish
when the RX DMA writes are visible to the CPU.

Thanks,
Fil

