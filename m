Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24815606A686
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 14:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0h1whF5r;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OkjuD12+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=; b=0h1whF5rWu/F8Tv4GK24wwQnv4
	/5am1gU31iQGsfyW3KyjO05Ba2yWBBJ9aIle778ZhTZUJs2KsxR2FQWViGIDBu5uF7TyjNkflbysB
	w42fi1R0Q/4SA0fqSXZHTtDh5A5pMYqgU46Y8eTy3BK2GX9hQ5455ZLlkpGlWLchcwbJNs7X3aMpM
	+bRIt39NNmIxMhowVf2HpM4ycXd8D3da6kleEwomlUPEtcSQGU0BI8co11SBSC6GAG10rM4BKijGo
	hMLmDoinzGVa7dKOxoJKKisnuLbQe0t4KhZ5/19YC/tWp6go9FAt8iVCJ2VQvdqAfOFC0O6N8RVl8
	ignpkmEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqIY-0000000E4Dj-2P9A;
	Wed, 16 Dec 2026 14:48:06 +0000
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqIT-0000000E4Cv-2sK8
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 14:48:05 +0000
Received: by mail-yw1-x112a.google.com with SMTP id 00721157ae682-8b4efdc8c20so16811857b3.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 06:48:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797432479; cv=none;
        d=google.com; s=arc-20260327;
        b=Ch5YKAtuzVNhtz1+Hp1fbXHrrsVkggnQm5jXh3bd2ElEY0yxn4ktvmCIYw6sKclPs9
         2VVpykwDGYEq6D15V3DBK3cbXC/Ucsg7c1L3ecZD9rmFTf/eUtf+yxmXPxEHUy6BIqCF
         QgB4na5h5eHU4ihUHh9+1LxhpemBzQ05ttugvOFCgR4OaXBlLW+31ylvQxYstNrRUkkd
         5nOK0zEsUsP1zdZyZoD01P5bk8xSww02By8SVq+/xhQmxdIllFO7xbv7okzamPhB9twP
         v2f+P86XL5LxOcx+PcxFXiGBNbkJaz6Pv+k306TtqlNHhHQEEU//RFgGWhC7VHCSFfgF
         cMhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=;
        fh=G5HWKHSRjZUfs1jkyDxGNeIOwEKoT8AEf7JTLLIODx8=;
        b=eym/9bt3HuxNG/hjK93beZDS8azhV38eDF2Btz+VufsbQBHN72scw6Eq4VyxxzLzEQ
         1ueYjL/3uDTAeTaX/Otw6cHoEjBAXp9Cq6GWnD0AJb14sEkrzyM5cRoDSylWNRz+cupI
         7TOnyUNy4T/jkxN+PkKpvT7kS4vlNRVIkp5o3XSvVNnOurWCNhCJP+iEUcTc43BrfS/D
         LrIM9VlfiDx5LNpOHLjPD/1dDt4PM0KMoeK6b+AW2i2tAg6pI5QEKXC0oKiIzMlJCy07
         PWWnXCUvkLugp1z8RVNv7Rt3AuEp+4ZLx+kVvA/EOcUtk5pAbw46rIZXQeaBjOk++K3s
         cfBw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797432479; x=1798037279; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=;
        b=OkjuD12+y/kReY+icElfPY+YpintyeVYr7HFZgU4tA22jsv8Di8FSP2jKOTISy6gVf
         CpFJxn5UsH4DhNCgSY/9Fq9sexoPzInJcWXT2ALoV5tO34DcYWXpVfFp/pFx5o8t8/fv
         m43aXdUyi/iD9Pi4NogIg2Yc3mNoOJ02DVgx24L6JQS9capQsppJPl4t9SWGDdoFpUbf
         I8jDUO9tAYp5NB3f+ZTFu3mihGe01+CB+5g3WaeMEbO/psdRxVmWVeHEIxJFcVSy6Ndp
         S903P6Q6uf7u2rZcsiY4B7rJNnLQeNTFZMcPgPfpWkC8zaDumWq91Tc59M05SM4BWZJd
         7Lsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432479; x=1798037279;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NECB5FEV3YmAoA0WkKbBd8sbQ1CY32d1R3zSo63L/7A=;
        b=KEzJB1dkgS7UFHX/jY1gDey64lyOwkq+V52Uem5zO91nxsG17g9Zu7JkP4b/za7qxj
         uatEVXmp12Qe8M99Um9g/QZ4YVlP7lQPm/Rry8V2MZ6cXyJGJnh7e9wti8nYSPG0fnfF
         0nMFhb/G+gfKVaa6JkQXoF4glaQbelUbLA6hfglWdAauYAYxtWt89yOQYBck9qSJatgg
         w+GAAfJ9j03VBfMbGeBcKu4O6tetYin/n1z+cQYBT0FwUmtuBXsCPyuPyABDWkQAfrrA
         6iHS656BQrTESDpqgm24srTBXmvJzYtUNSttf8kToc0awQh1NVa+OkxOWyrQ4/U7rpUD
         BCHg==
X-Forwarded-Encrypted: i=1; AL+hErHDTWe27o/eqVHtD+X6jNW37wSGoq+iMKPYD8Lh3zOZqWJtei2lVF/xvWkX+jtVDdL37S/L3Rs9RNXETHooWgDA@lists.infradead.org
X-Gm-Message-State: AB4q+uFlkc0aI+4YCOSFn+uLRibwotm0VUjHEvtg9ZM+jKtkz2wIp+ST
	ddANxjNZrxV5CHc1SMKZi8CkAoOnOP85UMxlwXfIz4w22+/TaIWiKFcMCf2M0TUyyHN/aEdE5Fd
	vNTaZ3quzsQFq55x+r3N+pMbycIrkMqJv/vyk4VA/pA==
X-Gm-Gg: AZFdTZfWSTIF0L7B2dLP7sUUee/ojTl7KnDG9h7rtpPY8TITPd4dBUZmB6ODVRY2G77
	MbHI0H8Za1NkbiAhucSeqiQ46mO+VFGh3Qg+hSWPYeNGBj3wnHeE1AhqZ8eWx2pkoOlevYeU5x5
	5uPP2ambBUeHG1JCXMok7JYXH3VPBvWosP9Q9+KYBHVxJQtPtqf8Z23s5m+oHtobyqb6JwtP3qf
	RgsJlrl/rS997eRcDS+BpZ48+YXR/BiyffpM9vsJXtbR8Ujh73g1teuVNK/t/kVEodxG6RE9M4h
	3SWMxyKsWlz5eriOvcHL7Oqc8kVYjfpXBDreaBmfvOw1Xzhi0ezxTMqTouExAGMvytxHi5Wkvv0
	9DnsZpKqcWTsoXXp44tARB1/prUOz1J9yZixxQrrGJRb44efw9wT67U33qL+L7rW+bb4ck8DBwn
	BLP/i8qi5dnagONPCS
X-Received: by 2002:a05:690c:6602:b0:8b4:c9f5:522a with SMTP id
 00721157ae682-8b7bf25104cmr11641397b3.22.1797432479144; Wed, 16 Dec 2026
 06:47:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
In-Reply-To: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
From: Mathieu Poirier <mathieu.poirier@linaro.org>
Date: Wed, 16 Dec 2026 08:47:47 -0600
X-Gm-Features: Aa3M54r84s5k53U1EBg8Uu1GUvH6UT6xuE8lYxtKafw3RpMN0bAEC7Y6cRB0t7g
Message-ID: <CANLsYkx4KQyuW7G7qN0qRZjPTXTJpvNzXUAAk8aSTE57ikJX4w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/3] remoteproc: Add ASPEED AST2600 SSP support
To: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, linux-remoteproc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_064801_741371_44A67678 
X-CRM114-Status: GOOD (  23.25  )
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Although your work is currently second in my queue, I likely won't
have time to review it before the holiday break.  As such, it won't be
until January before I get to it.

Regards,
Mathieu

On Tue, 15 Dec 2026 at 21:37, Prasanth Kumar Padarthi
<prasanth.padarthi10@gmail.com> wrote:
>
> The AST2600 includes an on-chip Cortex-M3 Secondary Service Processor
> (SSP) that can run fault-isolated OpenBMC offload workloads alongside
> the Cortex-A7. This RFC series introduces the Devicetree binding,
> remoteproc driver, and disabled-by-default aspeed-g6.dtsi nodes for
> the SSP.
>
> The SWVIC mailbox controller has been split out and submitted
> separately as [PATCH v1 0/2] ("ASPEED AST2600 SWVIC mailbox support"),
> which this series builds on.
>
> This series remains RFC because firmware loading and start are still
> gated pending two hardware clarifications from ASPEED:
> 1. When stopping or reloading an active SSP via SCUA00 (asserting CM3
>    reset / clearing enable), is a bounded settling delay (such as 1 ms)
>    sufficient to guarantee in-flight SSP DDR transactions have completed
>    or been canceled before Linux overwrites the DDR window, or is there
>    a status bit to poll?
> 2. Does the SSP have a separate SCU clock gate that Linux should manage
>    via the clock framework, or is SCUA00 sufficient? (ast2600-clock.h
>    currently exports no SSP-specific clock or reset IDs.)
>
> Changes since RFC v1:
> - Split the SWVIC mailbox binding and driver into a separate non-RFC
>   series.
> - Reordered standard properties before aspeed,scu and added a complete
>   example to aspeed,ast2600-ssp.yaml.
> - Cleaned up driver headers, Kconfig wording, and probe validation.
>
> Validation (Linux 7.4-rc6 base):
> - ARM and ARM64 COMPILE_TEST driver-object builds passed with W=1.
> - aspeed,ast2600-ssp.yaml and its compiled example passed dt_binding_check.
> - scripts/checkpatch.pl --strict reported zero errors.
> - A prior lab build on an ASRock Rack B650D4U (AST2600 A3) verified ELF
>   boot and bidirectional SWVIC doorbells using a cooperative-stop test
>   firmware.
>
> AI assistance was used for driver revisions and patch text. Hardware
> tests were run by the submitter.
>
> Prasanth Kumar Padarthi (3):
>   dt-bindings: remoteproc: Add ASPEED AST2600 SSP
>   remoteproc: Add ASPEED AST2600 SSP driver
>   ARM: dts: aspeed-g6: Add SWVIC and SSP nodes
>
>  .../remoteproc/aspeed,ast2600-ssp.yaml        | 114 ++++++++++++++
>  arch/arm/boot/dts/aspeed/aspeed-g6.dtsi       |  29 ++++
>  drivers/remoteproc/Kconfig                    |  14 ++
>  drivers/remoteproc/Makefile                   |   1 +
>  drivers/remoteproc/aspeed_ast2600_ssp.c       | 146 ++++++++++++++++++
>  5 files changed, 304 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
>  create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp.c
>
>
> base-commit: 4083b4f1d813b8bf9ab46f41b85459b90a0e827d
> --
> 2.47.3
>

