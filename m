Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 171DC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 07:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tLs044O+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PtJF1lHq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:Cc:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LNmMm+YBiSDTpUhTWD6lvcDk6wUuaWxRDqK9ffz2nLw=; b=tLs044O+GGhfndDrhF5leIwOQi
	OUsyyb+oBThZhgoeI3Njc/o1opLhc2utyK3EC/q/4kvxgcsvqNmliyxRrPeDO9Bmj4mAFbAqc9DfH
	ACI0Ix0Tq+1avC8rG/L+BSoyg/V7FkrifSlUOclgeB6K5oo+TGpd7JImu+sVRIZxesP6WtC6BaYQI
	11av4jp1xZDlgnpNOqdUK2bsjesWRI5yHqrwFPVOVyMuOuiXh9qNb4meXF0zQDYKKj7rvHT6FUDs2
	3g5vMODdSU+FWzpD+DP3U9GT2o7HW62NGD41ITuh5DHJwbxyI2aOGRCO8KM39cSf9ZgFSvBS5y3/m
	GygmCo5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdj1F-0000000CmUs-002q;
	Wed, 16 Dec 2026 07:01:45 +0000
Received: from mail-qv1-xf2a.google.com ([2607:f8b0:4864:20::f2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdj1C-0000000CmTu-0OXO
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 07:01:43 +0000
Received: by mail-qv1-xf2a.google.com with SMTP id 6a1803df08f44-920fed989b2so13718586d6.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 23:01:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797404501; cv=none;
        d=google.com; s=arc-20260327;
        b=gKK1awj/Uxu6OY+4lJIfBPe80E1T/jmLLy6PpLkogzXhRWkRw/zksOFjlNFlIlOnxS
         W7Rfvz+2LS+ijPoV0dsYExB9du9Dth3mLbZt64CrIPDWzU5CPyX2tOf34Z/aZkchINy+
         JoGiBq1dxbgTJ+5tBvQI4VJOqW4FrGVekfmAxhq/ECZNgejJ8GnBeQpkMg7Exe03Qavh
         bpshECpk+bBcZ+6hq3BM+ojqDVTAT4zJyUI+nSGVYlo/PJ0DYWmwsyeyaGfJEESXJQik
         mQVmot544/uTZ2U6DqcTkcvJy/T29rBKmeYZxSJAahCDfDviCG4+B4zG9a22oNPr6IkN
         QVLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=LNmMm+YBiSDTpUhTWD6lvcDk6wUuaWxRDqK9ffz2nLw=;
        fh=yhEVZV7ULt12pvMIDJJrYxmzJVHWF9CIV1qJcbc5V8Y=;
        b=cQf/+WoBimvu1c24OJdwCtGk7v1ivSVK+pQtmf+Pbtqt8D40pceVd+84W/OkXGD2ke
         qQOF15VtW41yRHG5bCY47d1mqz68UhNRviIQWquBLJWzp8w7KBtQutOaKPVxyPVJL7hr
         QOzxPnLvGbuz9A4tDkx7qYDOFe60SVCmNKZnaPQv5VqP7UdVtw2RU9FUCi6k+V02cfIp
         CTDpdCdKjeiHY+iHajUSZ1nuXOhuSJ4CVFTnHlca3NmZFzA6DYcsOo8IYOFHSv+bsTtm
         CvGV8vJDK4FuXETrkEr6vRFT0z4Tvo5Iy4rYeKO/q4inwYNFcixaEDu2x/KwGLK22/2z
         QKuQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404501; x=1798009301; darn=lists.infradead.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LNmMm+YBiSDTpUhTWD6lvcDk6wUuaWxRDqK9ffz2nLw=;
        b=PtJF1lHq6U21LtZ/ivnns17SRyOwtZptUBOzXyAIqQg7Djr0u7G5ireMKVrMaqrmdO
         BrL3PyKvMNEbKNSzqF+5KwU6amxXl+9humODvUJpzdgEjTjPp+YnS5tuCpa2OqU1yVFj
         10lzgfp4d0xEh6s8Xw8gZyks8kHE95+goc5+S539QYyhyY9NB2vdgFiLDf6HVE5jjQ4q
         2k6/MmXGfo63t+70kTP5tRpHv5wqBLWU0d/SWOyqlPptsxFm+otr4mL81AIUwK9obr8/
         HNPgUEOZHpjjTd4woaN7aAKUxAaSCxWiINBZnnTGnY2IGd9M1h/b5laT28NVTj1Sxl9M
         yzcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404501; x=1798009301;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LNmMm+YBiSDTpUhTWD6lvcDk6wUuaWxRDqK9ffz2nLw=;
        b=qJEx+hGb6bZNvpt86hLI0p3JlvSmtQbo6JNzjSvG/Qo6iWiy7boj69qHuZDeyh63VC
         I7+3eXV1VKUunDCxVz8jmeEjCF+yN4uYZi2foRD0GSLuzCY+LyJ+sYpOtUXCbNtzm7Mu
         u2gE07R6pD3lov9erEAitYyKAuVI+OEU5R3Rc5ZjK54uP7bxE861rYhiHenGnxzH9f6a
         3GzAm+TmyNotyiyLNOqDp60pYQvSU84/9xxhiMyQD3wZ/i2dy4C3qoj8ZBe2iwWfc7ki
         4A7Cj1vvh18nGlTmUHxhvTr34G0ahJN9mo1Xw9UpzJ55277/lI5dmQTEzsYdzWRTahl6
         KlHg==
X-Forwarded-Encrypted: i=1; AL+hErFvHj7bP/FKW4n4VSTe/7BoPAN/HmPK6qS+v0RnFGFOKFqAHz9Kh8BnhFNvl+tNMNeV+sPehXccQFSojsuWdnd0@lists.infradead.org
X-Gm-Message-State: AB4q+uEgY47bssTDAF3CNZQZ1JPCDC8t3fUzIf0vRYw7gYLEV23Mmm2Q
	pfbBogk4o/RrclSdBhERzSmBCW2ibaksUmyBoT/ATZ3kiXWpjnlk1tPGEewrUknFxFj+sXUiMed
	03vLqb6XShdbwRyQltL0npq7x9tFlCbs=
X-Gm-Gg: AZFdTZcV1balIHBVoQtzUYyqvoeeekzRVPU07gHRe/1gI8LIv6YpHsTzgNu6kID+u0y
	zZxSYdYqW8mcYfvcWIcaNs0qz18GiCyEmYGPXk3nOfFQ3G+luS/BDqOFRCfPubyCJqDCPEQuTJg
	ewStPHbj/N6kIL7qtPNdekK47gwTuflMHEXKLyrlQyZ35vnm+Edtg2tdvoVPmLiIx7rEN2ryTR/
	+WD8scAHwbOiqt4xkvX8unwB69krPKpKbiMxpjQSzADlLG1H1NFAilwlx1LNwxOUOwvaQAnlr18
	GSyL3916jQAjuRY0uitOEGPBtHtzASaCSbwzyLaollxhS1RP44hSLApHfG4qAVrGJccrSTzgiFu
	e+3oBijol6ABfbs8VzTrF1kih4dyfhmsSHprqexkqS+el/Gvutj8yyuRlOhSS+ztc1HLihagVFA
	lOVciYQaURxaoU
X-Received: by 2002:a05:6214:45a1:b0:924:2aaa:8014 with SMTP id
 6a1803df08f44-924355fe8d6mr34102156d6.7.1797404500619; Tue, 15 Dec 2026
 23:01:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124224318.227478-1-ansuelsmth@gmail.com>
In-Reply-To: <20261124224318.227478-1-ansuelsmth@gmail.com>
From: "Christian Marangi (Ansuel)" <ansuelsmth@gmail.com>
Date: Wed, 16 Dec 2026 08:01:27 +0100
X-Gm-Features: Aa3M54rlhh3OMmSb4HnklsCMgpy92wuleiBhvpHKyYGDo2wpUVoW6pFZw48dAIs
Message-ID: <CA+_ehUxWMHav_dNwpfnQe=t_cZYJjFMygXdaGQgiKQHVw-qN9Q@mail.gmail.com>
Subject: Re: [PATCH v6 0/2] phy: airoha: add support for AN7583 PCIe PHY driver
To: Christian Marangi <ansuelsmth@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_230142_137953_3F1850A8 
X-CRM114-Status: GOOD (  19.07  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Il giorno mar 24 nov 2026 alle ore 23:43 Christian Marangi
<ansuelsmth@gmail.com> ha scritto:
>
> This small series introduce support for Airoha AN7583 Gen3 PCIe PHY.
>
> It's not possible to reuse the EN7581 code as the register changed between
> the 2 SoC and also the setup method changed (different calibration logic)
>
> Putting the PHY in a dedicated directory is also needed for other series
> current pending that will add USB PHY support.
>
> Also a dedicated schema is added as the register names is entirely
> different compared to EN7581.
>
> Changes v6:
> - Rebase on top of phy/next
> - Address suggestion by sashiko bot
>
> Changes v5:
> - Rebase on top of phy/next
> - Add Review tag
>
> Changes v4:
> - Add REGMAP_MMIO to kconfig
> - Better handle exit
> - Add additional info on QPHY usage
>
> Changes v3:
> - Improve example for Documentation patch
> - Deinit G3 PHY on QPHY error
>
> Changes v2:
> - Drop move patch (handled in different series)
> - Rework to regmap implementation
> - Rename files to more specific name
> - Add .exit logic
> - Drop QPHY in favor of external PHY handling
> - Update schema with new requirement and improve example
>   Link: https://lore.kernel.org/all/20260827122127.18874-1-ansuelsmth@gmail.com/
>
> Christian Marangi (2):
>   dt-bindings: phy: airoha: Document support for AN7583 Gen3 PCIe PHY
>   phy: airoha: add support for AN7583 Gen3 PCIe PHY driver
>
>  .../phy/airoha,an7583-pcie-gen3-phy.yaml      |  65 ++
>  MAINTAINERS                                   |   8 +
>  drivers/phy/airoha/Kconfig                    |  11 +
>  drivers/phy/airoha/Makefile                   |   1 +
>  drivers/phy/airoha/phy-an7583-pcie-regs.h     | 377 ++++++++
>  drivers/phy/airoha/phy-an7583-pcie.c          | 831 ++++++++++++++++++
>  6 files changed, 1293 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/phy/airoha,an7583-pcie-gen3-phy.yaml
>  create mode 100644 drivers/phy/airoha/phy-an7583-pcie-regs.h
>  create mode 100644 drivers/phy/airoha/phy-an7583-pcie.c
>
> --
> 2.55.0
>

Hi Vinod,

any news for this? It does have review tag and no complain form the bot...
I also checked and there isn't anything to rebase for phy/next.

