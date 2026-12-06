Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB4F606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 18:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PFmoM0SQ;
	dkim=pass (2048-bit key) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=ZNUG/P1k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rtEYNOVmKe75vPFuvwso2EwmhA54rM6vskPvW7eLJtM=; b=PFmoM0SQmWgzMA
	2Qjan5LaG6Wkn7QsOw6Vz3fTG1yMJGRo/NpFZiGD2c9XehqxrRTzYxRfhlFNWTXFhnmxL/C39fykX
	Va1DRKdKn7U0lyUAUTkIbsxIhWhaSLXhggGxqra0THFjxgQMWYGRv0fpWsD41/YW7NzYkndiyf6Ci
	31xEHLzB/9XGaPrt4nXnwlIY1iGgE1iiQ7eQK9Gg8zfUZkZCAztVoDcQRjzKGqqwIwAFpsVU+uDcv
	Myu0Cz8uIJ0sEs9TqSQzbve6oRHnZMyCqiGQcQoSO+GPWF/jUCy6rm/rWhrBPYvjmDPwW9un+Zi2m
	DZGtskglVc3CD/icBmdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaH7d-00000003xTR-12qJ;
	Sun, 06 Dec 2026 18:38:05 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaH7a-00000003xSJ-1Iu3
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 18:38:04 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c554097da5fso154296466b.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 10:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1796582279; x=1797187079; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rtEYNOVmKe75vPFuvwso2EwmhA54rM6vskPvW7eLJtM=;
        b=ZNUG/P1kM3OkaUwmB48Z0gYWbUbJGA0zb2pISMEwC4y87EYNE56vGNzy5PXvYKVEJ5
         Dzj7GBjF4LO3jQeZGum3/3VwS3dqaQw/1Jd/YA9Dz+G/n5jnbPUCty8P7WIINM+7LHNV
         DfPxBbjpuZy0ZehonGwLDgKZwKv3xcohozzW3rcZKM1EH0ucXEQoww1TGU3NDc8FP2X8
         npXwsNcHZns3JW04PMzJYLkW7XNFCctcSK+CjA6/rhmrY7ss8yaPMeJhYPxkvrwhUudk
         KX68fOu1h28FwaY/unsxkOlT/Mx0QKBtFeSx4rdUTrO+1J/Apc3kUe2I+XvrP2AK0Q94
         ifag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796582279; x=1797187079;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rtEYNOVmKe75vPFuvwso2EwmhA54rM6vskPvW7eLJtM=;
        b=S/t3QxbKEXCLcDVexL8wGt+E+bMCiP2dZ2L048lAvdAIZj3gdcsKT9ympZH/AW2zWA
         A1tqMhCdk7/NhXmqTlgZIsWSS0r0rA2sb5A8j0yA/Y4PRinDYccinWEwGOuQMUgrGhbN
         YIiecjO4C8EMw95tdFloFC60nWpfm9k8Yu8gik8xljKrdOR2MQ1GK7uYb5FCKPBkiGA+
         LOes5xXh2zQx26why9n194qioDhWHNPdHm//D2wfSvFwD391Txhr6i+Fqos1Cg2SLxEZ
         jeZOUoMOaAgW0lP3sku9E9oMi42GDqTiS7PEWrNkwst5oNjf+CiHMoCGAISBgOyo+ELI
         pezA==
X-Forwarded-Encrypted: i=1; AL+hErH7Ye4XTFdMNZo71ws9VS6LIa0B3wrcbdw40AdHDgydpm7p8/pwaNNmXvK0U2D5kiJbJ81Qs9HcSUllNZof9KpU@lists.infradead.org
X-Gm-Message-State: APuU4Z+u//FMSCcI4N2L31uccaPtocnASr2ZhtQNPCsq+K+chfbO/3XE
	9vXZqr8zNIqjIsurSkggQZmAFuJAhjwdqSsmk3Xh8rXngDoO28d6nauJ8Mq37ApW1Cy2t1F0QBy
	1YvmHgQ==
X-Gm-Gg: AZFdTZfk+5JKrMYWxxhZHRoQhNr5yv+tKXgO+WMIYl7FV7M9Gj8ryJxpih0EVzLNRha
	UWQiTA5YPLoXiN2bcHzQ7fOPD5Rddyo9PDaK4HJ6qx74DvY+1v4NswgqkPs69Jy95GuRiTyZMms
	kYupBfm+aXGKAN3iWgTeT4MV9+prsPIchFpIfpJVotQ977GH4BCmRCRCP9h7N8hU3e5uWvyNZa4
	sQJi7rVARP7CwB4wVauG6ftnXhA+aKJ6NxXg8qsjT5mUF6HfZrSXgtzbf/zvLIB68M3iWzLZ3kR
	iCAVCqFImuZTTIOGWGjnL03AgPEqbIgwbfNFFNJIsuHPS9Rx1xUjJ20AV4UFrex+IjWFQCpUlOt
	oOQhvGUbpmfj60qBXVEviGTWsB7k3vFOxdUwPeet9Kj5BQLSkVj5z6pCKj/AVv+bs2BVRlfHO+o
	rVhDM8YJX0n6fuHR2C85tu5McC7ua4wigH8eWr8pwPp5jPVgONzTSJR3lApL7V1RoEoJ5DEnOv/
	7Iy4582gXV5ErwrXVoeIJJVZf0MGS8UulOK8R7D1r80igXwd736MzotlQ4pYrB9QifBYYCWsbm2
	JI92a+9xhqbq1p8CZa4felbXBzpwNQCCO0PBf49ontjq4VPddajQ5ZYInFm+DsRJjc5d4oVx0Fi
	/u1ombjwvHuoXjGuAlx3asrocwIUGjqc/WyWzRS5swsQuNBVh86ljg0s0ol/4oqfxMf48czd+
X-Received: by 2002:a17:906:3718:b0:c52:6301:f577 with SMTP id a640c23a62f3a-c526301f6cfmr353308166b.30.1796582279415;
        Sun, 06 Dec 2026 10:37:59 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:8c4:d1d9:9134:b015? (2a02-a466-4d7a-0-8c4-d1d9-9134-b015.fixed6.kpn.net. [2a02:a466:4d7a:0:8c4:d1d9:9134:b015])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380300sm357124366b.23.2026.12.06.10.37.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 10:37:58 -0800 (PST)
Message-ID: <b5671e2a-c7c5-41dc-9b17-3f2f4d784a9a@pardini.net>
Date: Sun, 6 Dec 2026 19:37:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] arm64: dts: rockchip: Add Mixtile Blade 3
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_103802_388413_8F0444BE 
X-CRM114-Status: GOOD (  12.38  )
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 06/12/2026 18:38, Ricardo Pardini via B4 Relay wrote:
> This series adds support for the Mixtile Blade 3, a single board
> computer based on the Rockchip RK3588. It's notable as it has
> two FUSB302, and a U.2 edge connector that, with a breakout board,
> allows for PCIe endpoint mode.
> [ ... ]
> Patch 4 adds an overlay for a board-to-board PCIe link through the U.2
> breakout board, with one board in endpoint mode (tested Gen3 x2 with
> pci-epf-test). CHECK_DTBS gives one warning for it, vpcie3v3-supply on
> pcie-ep, as for the ROCK 5B endpoint overlay: the driver uses the
> supply in both modes, but the endpoint binding lacks it. I might send a
> binding fix separately later if you all agree.

Actually, Rob has already sent it [1] and it's in linux-next.

Sashiko flagged it as I based on v7.4-rc5.

Thanks,
Ricardo

[1] https://lore.kernel.org/all/20261109184948.477095-1-robh@kernel.org/



