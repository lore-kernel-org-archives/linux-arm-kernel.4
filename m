Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209F9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 07:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jbhXgePm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5LgRot4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r86iMJzN8MQLkfkse0kuNJnIB5thoqZjDV6m0Z77d+A=; b=jbhXgePmjwQKVW
	SPIji/rXz3kxt7dLpnixLwLY1+RJNM6/crXvAtbrs09pZpkO3D9lcjclVMQoVACpaoSPxUhGgEbZP
	7+jzAwEJ0nfAOqtO7a6LVtyNcJH7qiwg+tiTj3/PxqH8FzrxwNiqqBLOeiw3Pyo4a7lKinCSG9cy0
	4m1MOIvSXZWUIeA6YD4VWqpO0kZc4N3ncyxkAdJceO0vBgaJg/fwjawla1qoSZs2+rIKURFJqjfpf
	3MbcPLKeOALx6sl+5YKFjzW64sa+tW32f1FnG9t8ROtuiGW5p5q7P503ZqYVFAzhl7cZiBxH03UCT
	5HMHw3irJxh3fNswUWpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT8K-00000004mIS-13D5;
	Mon, 07 Dec 2026 07:27:36 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT8I-00000004mI8-2HGk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 07:27:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4EEAA43BF8;
	Mon,  7 Dec 2026 07:27:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FF3C1F00A07;
	Mon,  7 Dec 2026 07:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628454;
	bh=r86iMJzN8MQLkfkse0kuNJnIB5thoqZjDV6m0Z77d+A=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=U5LgRot41faiVuUrz3OcIEcayxeRQAnQHRhlLmryCYfqT8QryS5GX9WJ8JdnF5vT0
	 mWpX8h6ixQxtbHJtQNXPsV5wL22seEi3xq3t4pkQWHkMvcwcNEz+fNzl/45DBgjl0/
	 fVYgOihBLf0bhGTrtaWPpwMMACvcjpJm7OGv1iP9E7V+69LMZcpimrlG8CK8o+A1CU
	 OufxqF+dsI4NWwVRWKRNNB3yMf9Bq70O7IJhlj0FA6zgqyHmCdzKcRDvtc714HlSHA
	 BTKzFAtJP2cjc1gTMSb5kFdET+yb/JQvLLgqiQuPnV+319q7xZ5BK/e/HJmz59koBH
	 0TePg3WVrS9Ig==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 3/9] dt-bindings: arm: pmu: add Phytium FTC310 and
 FTC664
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
In-Reply-To: <20261204005905.29740-4-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
 <20261204005905.29740-4-idleassetsd@gmail.com>
Date: Mon, 07 Dec 2026 08:27:30 +0100
Message-Id: <179662845045.586375.9996628169801445567.b4-reply@b4>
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

On 2026-12-04 08:58 +0800, Harry Bit wrote:
> Document the PMU compatible strings for Phytium FTC310 and FTC664 ARMv8
> cores integrated in PE220x SoCs.
> 
> Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.
> 
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/pmu.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

