Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5047606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 07:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YcejzxIH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iijlr0Bn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gVqN3yRJSzS/UzDw+zp86add0DHU59ogHCNTIiwgp/8=; b=YcejzxIHqKFn8s
	vtOPF6PG4S4rrfSc5VseZbDVxh29/fd4NZjyVV3gX4UNrCaGhDt3L4Vl03CBe2T+CH7xO8mNIMVNF
	WDni2ak3bQCSlIHvWrwXeeG0LfgYUJPdKWVczd1FkioQM2NVtDLwSX+Tgax2hhVyG6QoKxe7tM5tN
	DcJy2rfciIJSJd9wIRE5l/l3FjfClBGw5MkuHRn5sGMvV+kowbVxPVdNOOV8r2mwSNF0TKznrBcUy
	QM3UZLQi58nXizZtKhWS1p7GTgGd7ZHaePEfSCP6YWgQ1003/jZozs00JT/RCdkyFTrOnusOovj0y
	ObiMMCesMwGq7UPdDdPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTBr-00000004nvi-3Gnp;
	Mon, 07 Dec 2026 07:31:15 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTBr-00000004nvY-0WAZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 07:31:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D9B7944941;
	Mon,  7 Dec 2026 07:31:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C35451F00A07;
	Mon,  7 Dec 2026 07:31:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628674;
	bh=gVqN3yRJSzS/UzDw+zp86add0DHU59ogHCNTIiwgp/8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Iijlr0BnEfuLlQuyaTSy9BWSh7d+lyhDDjbscOqWTafQkcUoWSG819xYgtwdbbGT9
	 dF9u7S/czZtjfILa76weXHKfhcZwKKcjkRIMsKH8BZ9UFDtiE2QFdNi5SlD8gKlyS2
	 q3iKADBwEAfw6/SDF74z9hEjoEmCxgkkD1ti84tiz01+ye31UsDGEtkw27gJKzryWI
	 Bb/E1ZkvWse6EytwmZictESllPhDoomnUvk5uOFZtY3cAFEheQJHirBVxBDdbVipfW
	 vCdnJ+iQgSFcqlo2uMDeJorB3bpqQ3gXXO+9Qh3CKGSxjzbuoA9X2c0H+681iYlPzV
	 DPXNjh2wswHkg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 7/9] arm64: dts: phytium: add PE2204 SoC and Phytium
 Pi V2.1 board dts
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Harry Bit <idleassetsd@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 soc@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261204005905.29740-8-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
 <20261204005905.29740-8-idleassetsd@gmail.com>
Date: Mon, 07 Dec 2026 08:31:10 +0100
Message-Id: <179662867069.586375.1845603699771499087.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-04 08:59 +0800, Harry Bit wrote:
> Add minimal bootable Device Tree sources for the Phytium PE2204 (E2000Q)
> SoC and Phytium Pi V2.1 (4 GiB) single-board computer, describing the
> big.LITTLE FTC664/FTC310 CPU topology, PSCI, one PMU per CPU type using
> GICv3 PPI partitions, GICv3/ITS, ARMv8 architected timer, memory layout,
> firmware reserved regions, and PL011 UART console with its fixed 100 MHz
> clock.
> 
> The low RAM bank ends at 0xfb000000 (omitting the top 80 MiB of the
> 2 GiB window, 0xfb000000-0xffffffff), which is permanently reserved for
> resident SCP/TF-A/OP-TEE secure firmware. The two explicit
> reserved-memory nodes protect additional resident TF-A/PBF firmware
> regions that the vendor U-Boot does not inject dynamically at boot time.
> 
> Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>.
> 
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
>  arch/arm64/boot/dts/Makefile                  |   1 +
>  arch/arm64/boot/dts/phytium/Makefile          |   2 +
>  .../boot/dts/phytium/pe2204-phytiumpi-v2.dts  |  51 ++++
>  arch/arm64/boot/dts/phytium/pe2204.dtsi       | 238 ++++++++++++++++++
>  4 files changed, 292 insertions(+)
>  create mode 100644 arch/arm64/boot/dts/phytium/Makefile
>  create mode 100644 arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v2.dts
>  create mode 100644 arch/arm64/boot/dts/phytium/pe2204.dtsi

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

